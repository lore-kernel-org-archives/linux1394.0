Message-Id: <200508041940.j74Je2uC000371@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
Subject: [PATCH] sbp2: merge from mainline
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug  4 12:41:34 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

merge from mainline:
fix some warnings after -Wno-def was added to global CFLAGS
original patch by Olaf Hering, 27 July 2005, slightly touched up

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Index: trunk/sbp2.c
===================================================================
--- trunk/sbp2.c	(revision 1316)
+++ trunk/sbp2.c	(working copy)
@@ -167,12 +167,11 @@
 
 /*
  * Debug levels, configured via kernel config, or enable here.
+ * 0 = no debugging, 1 = verbose log, 2 = excessive debug log
  */
-
+#define CONFIG_IEEE1394_SBP2_DEBUG 0
 /* #define CONFIG_IEEE1394_SBP2_DEBUG_ORBS */
 /* #define CONFIG_IEEE1394_SBP2_DEBUG_DMA */
-/* #define CONFIG_IEEE1394_SBP2_DEBUG 1 */
-/* #define CONFIG_IEEE1394_SBP2_DEBUG 2 */
 /* #define CONFIG_IEEE1394_SBP2_PACKET_DUMP */
 
 #ifdef CONFIG_IEEE1394_SBP2_DEBUG_ORBS





