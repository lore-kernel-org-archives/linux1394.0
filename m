Message-ID: <47E18163.1080200@joow.be>
Date: Wed, 19 Mar 2008 22:10:59 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: iso transmit cycle skip patch
Content-Type: multipart/mixed; boundary="------------020604040300050200010906"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------020604040300050200010906
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Dear,

I would like to propose the attached patch for review and inclusion. It 
addresses the isochronous transmit issue I raised a few weeks ago.

As it seems, some host controllers have issues that can cause them to 
skip cycles now and then when using large packets. I suspect that this 
is due to DMA not succeeding in time. If the transmit fifo can't contain 
more than one packet (big packets), the DMA should provide a new packet 
each cycle (125us). I am under the impression that my current PCI 
express test system can't guarantee this.

In any case, the attached patch tries to provide a workaround as follows:
The DMA program descriptors are modified such that when an error occurs, 
the DMA engine retries the descriptor the next cycle instead of 
stalling. This way no data is lost. The side effect of this is that 
packets are sent with one cycle delay. This however might not be that 
much of a problem for certain protocols (e.g. AM824). If they use 
padding packets for e.g. rate matching they can drop one of those to 
resync the streams.

The amount of skips between two userspace wakeups is counted. This 
number is then propagated to userspace through the upper 16 bits of the 
'dropped' parameter. This allows unmodified userspace applications due 
to the following:
1) libraw simply passes this dropped parameter to the user application
2) the meaning of the dropped parameter is: if it's nonzero, something 
bad has happened. The actual value of the parameter at this moment does 
not have a specific meaning.

A libraw client can then retrieve the number of skipped cycles and 
account for them if needed.

Comments welcome,

Pieter Palmers
ffado.org

--------------020604040300050200010906
Content-Type: text/x-patch;
 name="iso_xmit_cycle_skip.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="iso_xmit_cycle_skip.patch"

diff -u ieee1394-2.6.22-14-rt-std/iso.h ieee1394-2.6.22-14-rt-1/iso.h
--- ieee1394-2.6.22-14-rt-std/iso.h	2008-01-01 21:30:16.000000000 +0100
+++ ieee1394-2.6.22-14-rt-1/iso.h	2008-03-06 10:50:49.000000000 +0100
@@ -123,6 +123,8 @@
 
 	/* how many times the buffer has overflowed or underflowed */
 	atomic_t overflows;
+	/* how many cycles were skipped for a given context */
+	atomic_t skips;
 
 	/* Current number of bytes lost in discarded packets */
 	int bytes_discarded;
diff -u ieee1394-2.6.22-14-rt-std/ohci1394.c ieee1394-2.6.22-14-rt-1/ohci1394.c
--- ieee1394-2.6.22-14-rt-std/ohci1394.c	2008-01-01 21:30:16.000000000 +0100
+++ ieee1394-2.6.22-14-rt-1/ohci1394.c	2008-03-19 21:55:26.000000000 +0100
@@ -1882,6 +1882,8 @@
 	struct dma_prog_region prog;
 	struct ohci1394_iso_tasklet task;
 	int task_active;
+	int last_cycle;
+	atomic_t skips;
 
 	u32 ContextControlSet;
 	u32 ContextControlClear;
@@ -1918,6 +1920,8 @@
 	iso->hostdata = xmit;
 	xmit->ohci = iso->host->hostdata;
 	xmit->task_active = 0;
+	xmit->last_cycle = -1;
+	atomic_set(&iso->skips, 0);
 
 	dma_prog_region_init(&xmit->prog);
 
@@ -2015,6 +2019,27 @@
 		/* parse cycle */
 		cycle = le32_to_cpu(cmd->output_last.status) & 0x1FFF;
 
+		if (xmit->last_cycle > -1) {
+			int cycle_diff = cycle - xmit->last_cycle;
+			int skip;
+			
+			// unwrap
+			if(cycle_diff < 0) {
+				cycle_diff += 8000;
+				if(cycle_diff < 0) {
+					PRINT(KERN_ERR,
+						"bogus cycle diff %d\n", cycle_diff);
+				}
+			}
+			
+			skip = cycle_diff - 1;
+			if(skip > 0) {
+				DBGMSG("skipped %d cycles without packet loss", skip);
+				atomic_add(skip, &iso->skips);
+			}
+		}
+		xmit->last_cycle = cycle;
+
 		/* tell the subsystem the packet has gone out */
 		hpsb_iso_packet_sent(iso, cycle, event != 0x11);
 
@@ -2102,6 +2127,15 @@
 	prev->output_last.branchAddress = cpu_to_le32(
 		dma_prog_region_offset_to_bus(&xmit->prog, sizeof(struct iso_xmit_cmd) * next_i) | 3);
 
+	/* link the skip address to this descriptor itself
+	   this causes a context to skip a cycle whenever lost cycles
+	   or FIFO overruns occur, without dropping the data at that point
+	   the application should then decide whether this is an error condition
+	   or not. Some protocols can deal with this by dropping some rate-matching
+	   padding packets
+	*/
+	next->output_more_immediate.branchAddress = prev->output_last.branchAddress;
+
 	/* disable interrupt, unless required by the IRQ interval */
 	if (prev_i % iso->irq_interval) {
 		prev->output_last.control &= cpu_to_le32(~(3 << 20)); /* no interrupt */
diff -u ieee1394-2.6.22-14-rt-std/raw1394.c ieee1394-2.6.22-14-rt-1/raw1394.c
--- ieee1394-2.6.22-14-rt-std/raw1394.c	2008-01-01 21:30:16.000000000 +0100
+++ ieee1394-2.6.22-14-rt-1/raw1394.c	2008-03-06 11:06:47.000000000 +0100
@@ -2507,13 +2507,15 @@
 static void raw1394_iso_fill_status(struct hpsb_iso *iso,
 				    struct raw1394_iso_status *stat)
 {
+	int overflows = atomic_read(&iso->overflows);
+	int skips = atomic_read(&iso->skips);
 	stat->config.data_buf_size = iso->buf_size;
 	stat->config.buf_packets = iso->buf_packets;
 	stat->config.channel = iso->channel;
 	stat->config.speed = iso->speed;
 	stat->config.irq_interval = iso->irq_interval;
 	stat->n_packets = hpsb_iso_n_ready(iso);
-	stat->overflows = atomic_read(&iso->overflows);
+	stat->overflows = ((skips & 0xFFFF) << 16) | ((overflows & 0xFFFF));
 	stat->xmit_cycle = iso->xmit_cycle;
 }
 
@@ -2588,6 +2590,8 @@
 
 	/* reset overflow counter */
 	atomic_set(&iso->overflows, 0);
+	/* reset skip counter */
+	atomic_set(&iso->skips, 0);
 
 	return 0;
 }

--------------020604040300050200010906--



