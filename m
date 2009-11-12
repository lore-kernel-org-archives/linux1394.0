Date: Thu, 12 Nov 2009 17:38:48 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: [PATCH] my current set of patches attempting to get ffado working
Message-ID: <20091112223848.GA3473@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Note that all of these are experimental and don't completely work.
I'm posting them in case anyone else would like to try debugging from
this point.

These are all written by me, so
Signed-off-by: Jay Fenlason <fenlason@redhat.com>



The first patch is a slightly bugfixed version of the firewire-ohci patch I
posted last night.  With it, firewire-ohci passes the cycle of
successfully transmitted iso packets to userspace in the iso interrupt event.

-----------------------------------------------------------------------------
--- fedora-12/drivers/firewire/ohci.c.orig	2009-09-09 18:13:59.000000000 -0400
+++ fedora-12/drivers/firewire/ohci.c	2009-11-12 17:17:21.000000000 -0500
@@ -1890,15 +1890,32 @@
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
+		 * The iso header is byteswapped to little endian by
+		 * the controller, but the remaining header quadlets
+		 * are big endian.  We want to present all the headers
+		 * as big endian, so we have to swap the first quadlet.
+		*/
+		*(u32 *) (ctx->header + i) = __swab32(pd->res_count);
+		ctx->header_length += 4;
+	}
+	if (le16_to_cpu(last->control) & DESCRIPTOR_IRQ_ALWAYS) {
 		ctx->base.callback(&ctx->base, le16_to_cpu(last->res_count),
-				   0, NULL, ctx->base.callback_data);
-
+				   ctx->header_length, ctx->header, ctx->base.callback_data);
+		ctx->header_length = 0;
+	}
 	return 1;
 }
 
@@ -2095,7 +2112,7 @@
 		return -ENOMEM;
 
 	if (!p->skip) {
-		d[0].control   = cpu_to_le16(DESCRIPTOR_KEY_IMMEDIATE);
+		d[0].control   = cpu_to_le16(DESCRIPTOR_STATUS | DESCRIPTOR_KEY_IMMEDIATE);
 		d[0].req_count = cpu_to_le16(8);
 
 		header = (__le32 *) &d[1];
@@ -2095,7 +2115,7 @@ static int ohci_queue_iso_transmit(struc
 		return -ENOMEM;
 
 	if (!p->skip) {
-		d[0].control   = cpu_to_le16(DESCRIPTOR_KEY_IMMEDIATE);
+		d[0].control   = cpu_to_le16(DESCRIPTOR_STATUS | DESCRIPTOR_KEY_IMMEDIATE);
 		d[0].req_count = cpu_to_le16(8);
 
 		header = (__le32 *) &d[1];

-----------------------------------------------------------------------------

The second one modifies libraw1394 to use this information when
calling the application's iso streaming callbacks.  It also changes
the way cycles are calculated on receive packets, but it will only
materially affect running against kernels old enough that they don't
pass receive timestamps to userspace.

It also includes previously discussed changes to the way interrupt
intervals are computed with the new stack.

----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--- libraw1394-2.0.4/src/fw-iso.c.iso	2009-06-09 00:24:19.000000000 -0400
+++ libraw1394-2.0.4/src/fw-iso.c	2009-11-12 16:57:54.000000000 -0500
@@ -70,13 +70,12 @@ queue_packet(fw_handle_t handle,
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
@@ -90,6 +89,11 @@ queue_xmit_packets(raw1394handle_t handl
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
@@ -119,7 +123,21 @@ int fw_iso_xmit_start(raw1394handle_t ha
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
 		start_iso.cycle  = start_on_cycle;
@@ -131,12 +149,7 @@ int fw_iso_xmit_start(raw1394handle_t ha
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
@@ -169,7 +182,22 @@ flush_recv_packets(raw1394handle_t handl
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
 
@@ -182,6 +210,8 @@ flush_recv_packets(raw1394handle_t handl
 
 		if (header_has_timestamp)
 			cycle = be32_to_cpu(*p++) & 0x1fff;
+		else
+			cycle++;
 
 		d = fwhandle->iso.recv_handler(handle, fwhandle->iso.tail, len,
 					     channel, tag, sy, cycle, dropped);
@@ -189,7 +219,6 @@ flush_recv_packets(raw1394handle_t handl
 			/* FIXME: we need to save the headers so we
 			 * can restart this loop. */
 			break;
-		cycle++;
 
 		fwhandle->iso.tail += fwhandle->iso.max_packet_size;
 		fwhandle->iso.packet_count--;
@@ -256,8 +285,31 @@ static int handle_iso_event(raw1394handl
 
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
+			cycle = interrupt->header[interrupt->header_length/4 - 1];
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
@@ -392,8 +444,10 @@ iso_init(fw_handle_t handle, int type,
 	}
 
 	handle->iso.type = type;
+	if (irq_interval == 0) /* really interrupt for each packet */
+		irq_interval = 1;
 	if (irq_interval < 0)
-		handle->iso.irq_interval = 256;
+		handle->iso.irq_interval = buf_packets / 4;
 	else
 		handle->iso.irq_interval = irq_interval;
 	handle->iso.xmit_handler = xmit_handler;


-----------------------------------------------------------------------------

The third modifies IsoHandler.cpp to pass cycle -1 to the start
function instead of 0.  For some reason (yet to be investigated), juju
iso transmission hangs when you specify anything other than -1.

-----------------------------------------------------------------------------
Index: src/libieee1394/IsoHandler.cpp
===================================================================
--- src/libieee1394/IsoHandler.cpp	(revision 1700)
+++ src/libieee1394/IsoHandler.cpp	(working copy)
@@ -87,7 +87,7 @@
    , m_dont_exit_iterate_loop( true )
    , m_State( eHS_Stopped )
    , m_NextState( eHS_Stopped )
-   , m_switch_on_cycle(0)
+   , m_switch_on_cycle(-1)
 #ifdef DEBUG
    , m_packets ( 0 )
    , m_dropped( 0 )
@@ -114,7 +114,7 @@
    , m_prebuffers( 0 )
    , m_State( eHS_Stopped )
    , m_NextState( eHS_Stopped )
-   , m_switch_on_cycle(0)
+   , m_switch_on_cycle(-1)
 #ifdef DEBUG
    , m_packets ( 0 )
    , m_dropped( 0 )
@@ -142,7 +142,7 @@
    , m_prebuffers( 0 )
    , m_State( eHS_Stopped )
    , m_NextState( eHS_Stopped )
-   , m_switch_on_cycle(0)
+   , m_switch_on_cycle(-1)
 #ifdef DEBUG
    , m_packets( 0 )
    , m_dropped( 0 )
-----------------------------------------------------------------------------

With these patches, jackd/ffado starts up enough that it says

191946587141: Error (IsoHandler.cpp)[ 727] requestEnable: Enable requested on enabled stream
191946587217: Error (StreamProcessor.cpp)[1209] scheduleStartDryRunning: Could not start handler for SP 0x1480600
191946587248: Error (StreamProcessorManager.cpp)[ 405] startDryRunning: Could not put SP 0x1480600 into the dry-running state

Which I have not yet managed to debug.  Still, it's progress.



