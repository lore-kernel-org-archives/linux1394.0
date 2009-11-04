Date: Wed, 4 Nov 2009 16:11:03 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: [patch] libraw1394: make ffado test programs run under juju
Message-ID: <20091104211103.GA8997@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

So far I've found two problems with trying to make ffado work with
juju

1: libraw1394 takes a negative irq interval to mean "every 256
packets" with the juju backend, which doesn't work well if you don't
queue that many.  Use buf_packets / 4 like the ieee1394 version.

2: juju does lot like it if you start iso xmission without having any
packets queued.  Transmission does not start when you eventually get
around to queueing packets.  Reorder fw_iso_xmit_start so that there's
at least one packet queued when transmission is started.

Signed-off-by: Jay Fenlason <fenlason@redhat.com>

--- libraw1394-2.0.4/src/fw-iso.c.iso	2009-06-09 00:24:19.000000000 -0400
+++ libraw1394-2.0.4/src/fw-iso.c	2009-11-04 15:58:55.000000000 -0500
@@ -110,7 +110,6 @@ int fw_iso_xmit_start(raw1394handle_t ha
 			   int prebuffer_packets)
 {
 	fw_handle_t fwhandle = handle->mode.fw;
-	struct fw_cdev_start_iso start_iso;
 	int retval;
 
 	if (prebuffer_packets == -1)
@@ -121,7 +120,14 @@ int fw_iso_xmit_start(raw1394handle_t ha
 
 	queue_xmit_packets(handle, prebuffer_packets);
 
+	retval = queue_xmit_packets(handle, fwhandle->iso.buf_packets);
+
+	if (retval)
+		return -1;
+
 	if (fwhandle->iso.prebuffer <= fwhandle->iso.packet_count) {
+		struct fw_cdev_start_iso start_iso;
+
 		start_iso.cycle  = start_on_cycle;
 		start_iso.handle = 0;
 
@@ -131,12 +137,7 @@ int fw_iso_xmit_start(raw1394handle_t ha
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
@@ -392,8 +393,10 @@ iso_init(fw_handle_t handle, int type,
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



