Date: Wed, 11 Nov 2009 18:30:08 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: [RFC patch] firewire: pass cycle of transmitted ISO packets to
	userspace
Message-ID: <20091111233008.GA31862@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This patch changes the behavior of the FW_CDEV_EVENT_ISO_INTERRUPT
event for transmitted packets.  Previously, the header_length was
always zero, and no headers were passed to userspace.  Now, there is a
single quadlet for each packet that was transmitted, showing the cycle
that the packet was transmitted on.  Once libraw1394 is modified to
use this information, it will (I hope) allow ffado to correctly
synchronize its input and output streams.

I'm not convinced that this is correct, but it returned valid looking
values once when I ran it under my "irmtool" test program.  Once.
I'll test it more tomorrow.

Why are the headers byteswapped to big-endian?  Because we do so for
receive packets, and I wanted to be foolishly consistent.

Signed-off-by: Jay Fenlason <fenlason@redhat.com>


 ohci.c |   24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

--- fedora-12/drivers/firewire/ohci.c.orig	2009-09-09 18:13:59.000000000 -0400
+++ fedora-12/drivers/firewire/ohci.c	2009-11-11 18:19:30.000000000 -0500
@@ -1890,14 +1890,30 @@ static int handle_it_packet(struct conte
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
 	if (le16_to_cpu(last->control) & DESCRIPTOR_IRQ_ALWAYS)
 		ctx->base.callback(&ctx->base, le16_to_cpu(last->res_count),
-				   0, NULL, ctx->base.callback_data);
+				   ctx->header_length, ctx->header, ctx->base.callback_data);
 
 	return 1;
 }
@@ -2095,7 +2111,7 @@ static int ohci_queue_iso_transmit(struc
 		return -ENOMEM;
 
 	if (!p->skip) {
-		d[0].control   = cpu_to_le16(DESCRIPTOR_KEY_IMMEDIATE);
+		d[0].control   = cpu_to_le16(DESCRIPTOR_STATUS | DESCRIPTOR_KEY_IMMEDIATE);
 		d[0].req_count = cpu_to_le16(8);
 
 		header = (__le32 *) &d[1];



