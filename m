Subject: svn version 1063
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1064251929.6656.18.camel@stevek.acms.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep 22 10:33:06 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Am I missing something or should the change below, committed in 1063, be
applied to the other cases in handle_incoming_packet()?

--- trunk/ieee1394_core.c       (revision 1062)
+++ trunk/ieee1394_core.c       (revision 1063)
@@ -820,6 +820,8 @@
                 if (rcode >= 0) {
                         fill_async_readblock_resp(packet, rcode, length);
                         send_packet_nocare(packet);
+                } else {
+                        free_hpsb_packet(packet);
                 }
                 break;


The TCODE_LOCK_REQUEST case already has the call to free_hpsb_packet().

-- 
Steve Kinneberg
ACM Systems, Inc.
(916) 463-7987
kinnebergsteve at acmsystems dot com




