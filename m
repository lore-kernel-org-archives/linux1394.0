Date: Wed, 30 May 2007 22:11:52 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] firewire: combine bitfield in userspace ABI
Message-ID: <tkrat.357cade7c52747f0@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

This should reduce the chance of unwanted surprises by different
compiler implementations.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

Or make it a single __u32 member and provide 6 get + 6 set macros?

Index: linux/include/linux/firewire-cdev.h
===================================================================
--- linux.orig/include/linux/firewire-cdev.h
+++ linux/include/linux/firewire-cdev.h
@@ -199,9 +199,9 @@ struct fw_cdev_create_iso_context {
 };
 
 struct fw_cdev_iso_packet {
-	__u16 payload_length;	/* Length of indirect payload. */
-	__u32 interrupt : 1;	/* Generate interrupt on this packet */
-	__u32 skip : 1;		/* Set to not send packet at all. */
+	__u32 payload_length : 16;	/* Length of indirect payload. */
+	__u32 interrupt : 1;		/* Generate interrupt on this packet */
+	__u32 skip : 1;			/* Set to not send packet at all. */
 	__u32 tag : 2;
 	__u32 sy : 4;
 	__u32 header_length : 8;	/* Length of immediate header. */

-- 
Stefan Richter
-=====-=-=== -=-= ====-
http://arcgraph.de/sr/




