Date: Wed, 30 May 2007 22:53:57 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: combine bitfield in userspace ABI
In-Reply-To: <20070530201830.GE4641@redhat.com>
Message-ID: <tkrat.06ec8e9c68a20db6@s5r6.in-berlin.de>
References: <tkrat.357cade7c52747f0@s5r6.in-berlin.de>
	<20070530201830.GE4641@redhat.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: Kristian H?gsberg <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> Wouldn't it be better to ditch the bitfields completely in favor of
> u8s?  When we use bitfields, we're doomed as soon as we encounter a
> compiler that allocates starting at the other end of a word.


From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: firewire: replace bitfield in userspace ABI by u8 members

to make it independent of compiler implementations.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/fw-cdev.c    |    4 ++++
 include/linux/firewire-cdev.h |   10 +++++-----
 2 files changed, 9 insertions(+), 5 deletions(-)

Index: linux/include/linux/firewire-cdev.h
===================================================================
--- linux.orig/include/linux/firewire-cdev.h
+++ linux/include/linux/firewire-cdev.h
@@ -200,11 +200,11 @@ struct fw_cdev_create_iso_context {
 
 struct fw_cdev_iso_packet {
 	__u16 payload_length;	/* Length of indirect payload. */
-	__u32 interrupt : 1;	/* Generate interrupt on this packet */
-	__u32 skip : 1;		/* Set to not send packet at all. */
-	__u32 tag : 2;
-	__u32 sy : 4;
-	__u32 header_length : 8;	/* Length of immediate header. */
+	__u8 interrupt;		/* 1 bit.  Generate interrupt on this packet. */
+	__u8 skip;		/* 1 bit.  Set to not send packet at all. */
+	__u8 tag;		/* 2 bits. */
+	__u8 sy;		/* 4 bits. */
+	__u8 header_length;	/* Length of immediate header. */
 	__u32 header[0];
 };
 
Index: linux/drivers/firewire/fw-cdev.c
===================================================================
--- linux.orig/drivers/firewire/fw-cdev.c
+++ linux/drivers/firewire/fw-cdev.c
@@ -720,6 +720,10 @@ static int ioctl_queue_iso(struct client
 		if (__copy_from_user(&u.packet, p, sizeof(*p)))
 			return -EFAULT;
 
+		if (p->interrupt > 1 || p->skip > 1 || p->tag > 3 ||
+		    p->sy > 15)
+			return -EINVAL;
+
 		if (ctx->type == FW_ISO_CONTEXT_TRANSMIT) {
 			header_length = u.packet.header_length;
 		} else {


-- 
Stefan Richter
-=====-=-=== -=-= ====-
http://arcgraph.de/sr/




