From: Olaf Hering <olh@suse.de>
Subject: [PATCH] signed mismatch in trunk/ieee1394_core.h
Message-ID: <20030615100623.GB8846@suse.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 15 03:07:09 2003
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

The -fsigned-char flag has been removed in 2.5.

drivers/ieee1394/ieee1394_transactions.c: In function `hpsb_free_tlabel':
drivers/ieee1394/ieee1394_transactions.c:179: warning: comparison is always false due to limited range of data type


Index: trunk/ieee1394_core.h
===================================================================
--- trunk/ieee1394_core.h       (revision 954)
+++ trunk/ieee1394_core.h       (working copy)
@@ -34,7 +34,7 @@ struct hpsb_packet {
         } __attribute__((packed)) state;
 
         /* These are core internal. */
-        char tlabel;
+        signed char tlabel;
         char ack_code;
         char tcode;
 

-- 
USB is for mice, FireWire is for men!



