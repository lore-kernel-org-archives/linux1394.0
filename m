Date: Thu, 19 Nov 2009 15:00:02 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: [PATCH firewire libraw1394 ffado] make ffado work with the new
	firewire stack
Message-ID: <20091119200002.GA15244@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Here is the final set of patches I used to get ffado to work with the
new firewire stack.  With these patches, I was able to start ardour
and record from and playback to my PreSonus Inspire1394 from a
(mostly) Fedora 12 system.  With these patches we can finally move
ahead on https://bugzilla.redhat.com/show_bug.cgi?id=456353 and get
ffado included in Fedora.

All these patches are
Signed-off-by: Jay Fenlason <fenlason@redhat.com>


Part 1 is three changes to drivers/firewire/ohci.c in the Linux
kernel.  One of the parts includes an ABI change, which is documented
in firewire-cdev.h.  I have posted (most of) the code changes
previously, but not the new documentation.

--- linux-2.6.31.x86_64/drivers/firewire/ohci.c.orig	2009-09-09 18:13:59.000000000 -0400
+++ linux-2.6.31.x86_64/drivers/firewire/ohci.c	2009-11-19 12:30:42.000000000 -0500
@@ -249,6 +249,17 @@ static inline struct fw_ohci *fw_ohci(st
 
 static char ohci_driver_name[] = KBUILD_MODNAME;
 
+#define OHCI_PARAM_QUIRK_DISABLE_DUAL_BUFFER	1
+#define OHCI_PARAM_QUIRK_BUS_RESET	2
+
+static int param_quirks;
+module_param_named(quirks, param_quirks, int, 0644);
+MODULE_PARM_DESC(quirks, "Hardware based quirks"
+	", Disable Dual Buffer = "	__stringify(OHCI_PARAM_QUIRK_DISABLE_DUAL_BUFFER)
+	", Enable bus reeset quirk = "		__stringify(OHCI_PARAM_QUIRK_BUS_RESET)
+	", or a combination, or all = -1)");
+
+
 #ifdef CONFIG_FIREWIRE_OHCI_DEBUG
 
 #define OHCI_PARAM_DEBUG_AT_AR		1
@@ -275,7 +286,7 @@ static void log_irqs(u32 evt)
 	    !(evt & OHCI1394_busReset))
 		return;
 
-	fw_notify("IRQ %08x%s%s%s%s%s%s%s%s%s%s%s%s%s\n", evt,
+	fw_notify("IRQ %08x%s%s%s%s%s%s%s%s%s%s%s%s%s%s\n", evt,
 	    evt & OHCI1394_selfIDComplete	? " selfID"		: "",
 	    evt & OHCI1394_RQPkt		? " AR_req"		: "",
 	    evt & OHCI1394_RSPkt		? " AR_resp"		: "",
@@ -286,6 +297,7 @@ static void log_irqs(u32 evt)
 	    evt & OHCI1394_postedWriteErr	? " postedWriteErr"	: "",
 	    evt & OHCI1394_cycleTooLong		? " cycleTooLong"	: "",
 	    evt & OHCI1394_cycle64Seconds	? " cycle64Seconds"	: "",
+	    evt & OHCI1394_cycleInconsistent	? " cycleInconsistent"	: "",
 	    evt & OHCI1394_regAccessFail	? " regAccessFail"	: "",
 	    evt & OHCI1394_busReset		? " busReset"		: "",
 	    evt & ~(OHCI1394_selfIDComplete | OHCI1394_RQPkt |
@@ -293,6 +305,7 @@ static void log_irqs(u32 evt)
 		    OHCI1394_respTxComplete | OHCI1394_isochRx |
 		    OHCI1394_isochTx | OHCI1394_postedWriteErr |
 		    OHCI1394_cycleTooLong | OHCI1394_cycle64Seconds |
+		    OHCI1394_cycleInconsistent |
 		    OHCI1394_regAccessFail | OHCI1394_busReset)
 						? " ?"			: "");
 }
@@ -1439,6 +1452,20 @@ static irqreturn_t irq_handler(int irq, 
 			  OHCI1394_LinkControl_cycleMaster);
 	}
 
+	if (unlikely(event & OHCI1394_cycleInconsistent)) {
+		/*
+		 * We need to clear this event bit in order to make
+		 * cycleMatch ISO transmission work.  In theory we should
+		 * stop all running ISO transmission streams now, and restart
+		 * them at least least two cycles later.  In practice we
+		 * don't have a way to tell userspace what happened, so
+		 * we quietly hope that a Bus Reset came along somewhere
+		 * around now. . .  FIXME, but it won't be easy.
+		 */
+		if (printk_ratelimit())
+			fw_notify("isochronous cycle inconsistent\n");
+	}
+
 	if (event & OHCI1394_cycle64Seconds) {
 		cycle_time = reg_read(ohci, OHCI1394_IsochronousCycleTimer);
 		if ((cycle_time & 0x80000000) == 0)
@@ -1528,6 +1555,7 @@ static int ohci_enable(struct fw_card *c
 		  OHCI1394_reqTxComplete | OHCI1394_respTxComplete |
 		  OHCI1394_isochRx | OHCI1394_isochTx |
 		  OHCI1394_postedWriteErr | OHCI1394_cycleTooLong |
+		  OHCI1394_cycleInconsistent |
 		  OHCI1394_cycle64Seconds | OHCI1394_regAccessFail |
 		  OHCI1394_masterIntEnable);
 	if (param_debug & OHCI_PARAM_DEBUG_BUSRESETS)
@@ -1890,15 +1918,31 @@ static int handle_it_packet(struct conte
 {
 	struct iso_context *ctx =
 		container_of(context, struct iso_context, context);
+	int i;
+	struct descriptor *pd;
 
-	if (last->transfer_status == 0)
-		/* This descriptor isn't done yet, stop iteration. */
+	for (pd = d; pd <= last; pd++)
+		if (pd->transfer_status)
+			break;
+	if (pd > last)
+		/* Descriptor(s) not done yet, stop iteration */
 		return 0;
 
-	if (le16_to_cpu(last->control) & DESCRIPTOR_IRQ_ALWAYS)
+	i = ctx->header_length;
+	if (i + 4 < PAGE_SIZE) {
+		/*
+		 * Present this value as big-endian to match the receive code.
+		 */
+		*(__be32 *) (ctx->header + i) =
+			cpu_to_be32(((u32)pd->transfer_status<<16)|pd->res_count);
+		ctx->header_length += 4;
+	}
+	if (le16_to_cpu(last->control) & DESCRIPTOR_IRQ_ALWAYS) {
 		ctx->base.callback(&ctx->base, le16_to_cpu(last->res_count),
-				   0, NULL, ctx->base.callback_data);
-
+				   ctx->header_length, ctx->header,
+				   ctx->base.callback_data);
+		ctx->header_length = 0;
+	}
 	return 1;
 }
 
@@ -2426,6 +2470,9 @@ static int __devinit pci_probe(struct pc
 	version = reg_read(ohci, OHCI1394_Version) & 0x00ff00ff;
 	ohci->use_dualbuffer = version >= OHCI_VERSION_1_1;
 
+	if (param_quirks&OHCI_PARAM_QUIRK_DISABLE_DUAL_BUFFER)
+		ohci->use_dualbuffer = false;
+
 	/* dual-buffer mode is broken if more than one IR context is active */
 	if (dev->vendor == PCI_VENDOR_ID_AGERE &&
 	    dev->device == PCI_DEVICE_ID_AGERE_FW643)
@@ -2449,6 +2496,8 @@ static int __devinit pci_probe(struct pc
 			     dev->device == PCI_DEVICE_ID_APPLE_UNI_N_FW;
 #endif
 	ohci->bus_reset_packet_quirk = dev->vendor == PCI_VENDOR_ID_TI;
+	if (param_quirks&OHCI_PARAM_QUIRK_BUS_RESET)
+		ohci->bus_reset_packet_quirk = 1;
 
 	ar_context_init(&ohci->ar_request_ctx, ohci,
 			OHCI1394_AsReqRcvContextControlSet);
--- linux-2.6.31.x86_64/include/linux/firewire-cdev.h.orig	2009-11-18 17:07:42.000000000 -0500
+++ linux-2.6.31.x86_64/include/linux/firewire-cdev.h	2009-11-18 17:45:28.000000000 -0500
@@ -136,10 +136,18 @@
  * @header:	Stripped headers, if any
  *
  * This event is sent when the controller has completed an &fw_cdev_iso_packet
- * with the %FW_CDEV_ISO_INTERRUPT bit set.  In the receive case, the headers
- * stripped of all packets up until and including the interrupt packet are
- * returned in the @header field.  The amount of header data per packet is as
- * specified at iso context creation by &fw_cdev_create_iso_context.header_size.
+ * with the %FW_CDEV_ISO_INTERRUPT bit set.
+ *
+ * Note that the cycle value in the event may be significantly after the cycle
+ * in which the interrupt packet was transmitted or received.  The cycle
+ * value consists of the three low-order bits of cycleSeconds and the 13
+ * bits of cycleCount.
+ *
+ * In the receive case:
+ * The headers stripped of all packets up until and including the interrupt
+ * packet are returned in the @header field.  The amount of header data per
+ * packet is as specified at iso context creation by
+ * &fw_cdev_create_iso_context.header_size.
  *
  * In version 1 of this ABI, header data consisted of the 1394 isochronous
  * packet header, followed by quadlets from the packet payload if
@@ -156,6 +164,18 @@
  * 4 bits tcode, 4 bits sy, in big endian byte order.  Format of timestamp:
  * 16 bits invalid, 3 bits cycleSeconds, 13 bits cycleCount, in big endian byte
  * order.
+ *
+ * In the transmit case:
+ * Older versions (<=2.6.32) of the kernel always set header_length to zero,
+ * and included no headers.
+ * Newer kernels (>=2.6.33) set header_length to
+ * sizeof(__u32) * number_of_transmitted_headers and return a header containing
+ * the transfer status for the packet and the cycle timestamp of when the
+ * packet was transmitted (in big endian order)
+ * 16 bits of ohci transfer status (as defined in the ohci spec),
+ * 3 bits of cycle seconds,
+ * 13 bits of cycle count
+ *
  */
 struct fw_cdev_event_iso_interrupt {
 	__u64 closure;
@@ -512,8 +532,11 @@
 
 /**
  * struct fw_cdev_start_iso - Start an isochronous transmission or reception
- * @cycle:	Cycle in which to start I/O.  If @cycle is greater than or
- *		equal to 0, the I/O will start on that cycle.
+ * @cycle:	Second and cycle in which to start I/O.  If @cycle is greater
+ *		than or equal to 0, the I/O will start on that cycle.
+ *		This value contains the two low-order bits of the cycleSeconds
+ *		and the 13 bits of cycleCount in which the I/O will start.
+ *		If @cycle is negative, I/O will start immediately.
  * @sync:	Determines the value to wait for for receive packets that have
  *		the %FW_CDEV_ISO_SYNC bit set
  * @tags:	Tag filter bit mask.  Only valid for isochronous reception.



-----------------------------------------------------------------------------

Part 2 is changes to libraw1394.  One of them is (essentially) cosmetic:
setting fields of structs passed to the kernel via ioctl so that
valgrind will not complain about them.  The others are similar to the
patch I posted previously: One uses the new data from the kernel to
accurately calculate the cycle that outgoing packets will be
transmitted on.  Another tells the application correctly what cycles
the initial packets being transmitted will be transmitted on.
Another more accurately reports the cycle on which
receive packets were received.  (This one will only affect libraw1394
when used with older kernels, but I included it because I can't stand
buggy code.)

--- libraw1394-2.0.4/src/fw-iso.c.iso	2009-06-09 00:24:19.000000000 -0400
+++ libraw1394-2.0.4/src/fw-iso.c	2009-11-18 18:09:36.000000000 -0500
@@ -70,13 +70,12 @@
 }
 
 static int
-queue_xmit_packets(raw1394handle_t handle, int limit)
+queue_xmit_packets(raw1394handle_t handle, int limit, int cycle)
 {
 	fw_handle_t fwhandle = handle->mode.fw;
 	enum raw1394_iso_disposition d;
 	unsigned char tag, sy;
 	unsigned int len;
-	int cycle = -1;
 	unsigned int dropped = 0;
 
 	if (fwhandle->iso.xmit_handler == NULL)
@@ -90,6 +89,11 @@
 		switch (d) {
 		case RAW1394_ISO_OK:
 			queue_packet(fwhandle, len, 0, tag, sy);
+			if ( cycle >= 0 ) {
+				cycle++;
+				if ( cycle >= 8000 )
+					cycle %= 8000;
+			}
 			break;
 		case RAW1394_ISO_DEFER:
 		case RAW1394_ISO_AGAIN:
@@ -119,9 +123,25 @@
 	fwhandle->iso.prebuffer = prebuffer_packets;
 	fwhandle->iso.start_on_cycle = start_on_cycle;
 
-	queue_xmit_packets(handle, prebuffer_packets);
+	retval = queue_xmit_packets(handle, prebuffer_packets, start_on_cycle);
+	if (retval)
+		return -1;
+
+	if ( start_on_cycle >= 0 ) {
+		int tmp;
+
+		tmp = start_on_cycle + prebuffer_packets;
+		tmp %= 8000;
+		retval = queue_xmit_packets(handle, fwhandle->iso.buf_packets, tmp);
+	} else 
+		retval = queue_xmit_packets(handle, fwhandle->iso.buf_packets, -1);
+
+	if (retval)
+		return -1;
 
 	if (fwhandle->iso.prebuffer <= fwhandle->iso.packet_count) {
+		start_iso.sync = 0; /* Unused on xmit, but this shuts up valgrind */
+		start_iso.tags = 0; /* Unused on xmit, but this shuts up valgrind */
 		start_iso.cycle  = start_on_cycle;
 		start_iso.handle = 0;
 
@@ -131,12 +151,7 @@
 			return retval;
 	}
 
-	retval = queue_xmit_packets(handle, fwhandle->iso.buf_packets);
-
-	if (retval)
-		return -1;
-	else
-		fwhandle->iso.state = ISO_ACTIVE;
+	fwhandle->iso.state = ISO_ACTIVE;
 
 	return 0;
 }
@@ -169,7 +184,22 @@
 	p = interrupt->header;
 	end = (void *) interrupt->header + interrupt->header_length;
 	header_has_timestamp = fwhandle->abi_version >= 2;
-	cycle = interrupt->cycle;
+	/*
+	 * This is bogus, but it's the best we can do without accurate
+	 * timestamps.  Assume that the first packet was received
+	 * {number of packets} before the cycle recorded in the interrupt
+	 * event, and that each subsequent packet was received one cycle
+	 * later.  This also assumes that the interrupt event happened
+	 * immediately after the last packet was received.
+	 */
+	if ( ! header_has_timestamp ) {
+		cycle = interrupt->cycle;
+		cycle &= 0x1fff;
+		cycle += 8000;
+		cycle -= end - p;
+	} else
+		cycle = 0; /* SHUT UP GCC! */
+
 	dropped = 0;
 	d = RAW1394_ISO_OK;
 
@@ -182,6 +212,8 @@
 
 		if (header_has_timestamp)
 			cycle = be32_to_cpu(*p++) & 0x1fff;
+		else
+			cycle++;
 
 		d = fwhandle->iso.recv_handler(handle, fwhandle->iso.tail, len,
 					     channel, tag, sy, cycle, dropped);
@@ -189,7 +221,6 @@
 			/* FIXME: we need to save the headers so we
 			 * can restart this loop. */
 			break;
-		cycle++;
 
 		fwhandle->iso.tail += fwhandle->iso.max_packet_size;
 		fwhandle->iso.packet_count--;
@@ -256,8 +287,31 @@
 
 	switch (fwhandle->iso.type) {
 	case FW_CDEV_ISO_CONTEXT_TRANSMIT:
+	{
+		int cycle;
+
 		fwhandle->iso.packet_count -= fwhandle->iso.irq_interval;
-		return queue_xmit_packets(handle, fwhandle->iso.buf_packets);
+		if ( interrupt->header_length ) {
+			/*
+			 * Take the cycle of the last packet transmitted, add
+			 * the number of packets currently queued, plus one, and
+			 * that's the cycle number of the next packet to ask
+			 * for.
+			 */
+			cycle = be32_to_cpu(interrupt->header[interrupt->header_length/4 - 1]);
+			cycle &= 0x1fff;
+		} else {
+			/*
+			 * Bogusly faking it again.  Assume that the last packet
+			 * transmitted was transmitted on interrupt->cycle.
+			 */
+			cycle = interrupt->cycle;
+		}
+		cycle += fwhandle->iso.packet_count;
+		cycle++;
+		cycle %= 8000;
+		return queue_xmit_packets(handle, fwhandle->iso.buf_packets, cycle);
+	}
 	case FW_CDEV_ISO_CONTEXT_RECEIVE:
 		return flush_recv_packets(handle, interrupt);
 	default:
@@ -393,9 +447,11 @@
 
 	handle->iso.type = type;
 	if (irq_interval < 0)
-		handle->iso.irq_interval = 256;
+		handle->iso.irq_interval = buf_packets / 4;
 	else
 		handle->iso.irq_interval = irq_interval;
+	if (handle->iso.irq_interval == 0) /* really interrupt for each packet */
+		handle->iso.irq_interval = 1;
 	handle->iso.xmit_handler = xmit_handler;
 	handle->iso.recv_handler = recv_handler;
 	handle->iso.buf_packets = buf_packets;
--- libraw1394-2.0.4/src/fw.c.iso	2009-06-09 00:24:19.000000000 -0400
+++ libraw1394-2.0.4/src/fw.c	2009-11-18 18:09:27.000000000 -0500
@@ -1406,6 +1406,7 @@
 	resource.closure = ptr_to_u64(&event);
 	resource.channels = channel >= 0 ? 1ULL << channel : 0;
 	resource.bandwidth = bandwidth;
+	resource.handle = 0; /* Shut up valgrind */
 
 	ioctl_nr = mode == RAW1394_MODIFY_ALLOC ?
 		   FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE_ONCE :


-----------------------------------------------------------------------------

Part 3 is a change to ffado which removes the unused
m_dont_exit_iterate_loop variable and its accessors from IsoHandler.
Valgrind was showing the variable as unititialized on my system, and
it was preventing jackd from starting.


Index: src/libieee1394/IsoHandlerManager.cpp
===================================================================
--- src/libieee1394/IsoHandlerManager.cpp	(revision 1700)
+++ src/libieee1394/IsoHandlerManager.cpp	(working copy)
@@ -255,9 +255,6 @@
             if (h->canIterateClient()) {
                 events = POLLIN | POLLPRI;
                 no_one_to_poll = false;
-                // if we are going to poll() it, let's ensure
-                // it can run until someone wants it to exit
-                h->allowIterateLoop();
             }
             m_poll_fds_shadow[i].events = events;
         }
Index: src/libieee1394/IsoHandler.cpp
===================================================================
--- src/libieee1394/IsoHandler.cpp	(revision 1700)
+++ src/libieee1394/IsoHandler.cpp	(working copy)
@@ -84,7 +84,6 @@
    , m_Client( 0 )
    , m_speed( RAW1394_ISO_SPEED_400 )
    , m_prebuffers( 0 )
-   , m_dont_exit_iterate_loop( true )
    , m_State( eHS_Stopped )
    , m_NextState( eHS_Stopped )
    , m_switch_on_cycle(0)
@@ -422,19 +421,7 @@
     // iterate the client if required
     if(m_Client) {
         enum raw1394_iso_disposition retval = m_Client->putPacket(data, length, channel, tag, sy, pkt_ctr, dropped_cycles);

-        if (retval == RAW1394_ISO_OK) {
-            if (m_dont_exit_iterate_loop) {
-                return RAW1394_ISO_OK;
-            } else {
-                m_dont_exit_iterate_loop = true;
-                debugOutput(DEBUG_LEVEL_VERBOSE,
-                                "(%p) loop exit requested\n",
-                                this);
-                return RAW1394_ISO_DEFER;
-            }
-        } else {
-            return retval;
-        }
+        return retval;
     }
 
     return RAW1394_ISO_OK;
@@ -566,19 +553,7 @@
                          this, getTypeString(), *length, m_max_packet_size);
         }
         #endif
-        if (retval == RAW1394_ISO_OK) {
-            if (m_dont_exit_iterate_loop) {
-                return RAW1394_ISO_OK;
-            } else {
-                m_dont_exit_iterate_loop = true;
-                debugOutput(DEBUG_LEVEL_VERBOSE,
-                                "(%p) loop exit requested\n",
-                                this);
-                return RAW1394_ISO_DEFER;
-            }
-        } else {
             return retval;
-        }
     }
 
     *tag = 0;
Index: src/libieee1394/IsoHandler.h
===================================================================
--- src/libieee1394/IsoHandler.h	(revision 1700)
+++ src/libieee1394/IsoHandler.h	(working copy)
@@ -142,22 +142,7 @@
 
     bool canIterateClient(); // FIXME: implement with functor
 
-    /**
-     * @brief request that the handler exits the packet processing loop ASAP
-     *
-     * The raw1394 lib doesn't provide a means to stop the packet iteration loop
-     * except when the iterate callback returns a DEFER value. Calling this function
-     * will make the callback return DEFER ASAP.
-     */
-    void requestIterateLoopExit() {m_dont_exit_iterate_loop = false;};
-    /**
-     * @brief allow the handler to stay in the packet processing loop
-     *
-     * This resets the state set by requestIterateLoopExit()
-     */
-    void allowIterateLoop() {m_dont_exit_iterate_loop = true;};
 
-
     /**
      * @brief get last cycle number seen by handler
      * @return cycle number
@@ -202,7 +187,6 @@
 
     enum raw1394_iso_speed m_speed;
     unsigned int m_prebuffers;
-    bool m_dont_exit_iterate_loop;
 
     // the state machine
     enum EHandlerStates {




