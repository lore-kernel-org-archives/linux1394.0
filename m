From: Jody McIntyre <scjody@modernduck.com>
Subject: sbp2: make CONFIG_IEEE_SBP2_DEBUG #define match Linus's tree
Message-ID: <20050922213210.GW1114@conscoop.ottawa.on.ca>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep 22 14:34:30 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

An 'undefined symbol' problem related to CONFIG_IEEE_SBP2_DEBUG was fixed
differently in Linus's tree.  Make the fix here match that fix.

Signed-off-by: Jody McIntyre <scjody@steamballoon.com>

Index: ieee1394/sbp2.c
===================================================================
--- ieee1394.orig/sbp2.c
+++ ieee1394/sbp2.c
@@ -170,16 +170,13 @@ MODULE_DEVICE_TABLE(ieee1394, sbp2_id_ta
  * 0 = no debugging, 1 = verbose log, 2 = excessive debug log
  */
 
+#define CONFIG_IEEE1394_SBP2_DEBUG 0
 /* #define CONFIG_IEEE1394_SBP2_DEBUG_ORBS */
 /* #define CONFIG_IEEE1394_SBP2_DEBUG_DMA */
 /* #define CONFIG_IEEE1394_SBP2_DEBUG 1 */
 /* #define CONFIG_IEEE1394_SBP2_DEBUG 2 */
 /* #define CONFIG_IEEE1394_SBP2_PACKET_DUMP */
 
-#ifndef CONFIG_IEEE1394_SBP2_DEBUG
-#define CONFIG_IEEE1394_SBP2_DEBUG 0
-#endif
-
 #ifdef CONFIG_IEEE1394_SBP2_DEBUG_ORBS
 #define SBP2_ORB_DEBUG(fmt, args...)	HPSB_ERR("sbp2(%s): "fmt, __FUNCTION__, ## args)
 static u32 global_outstanding_command_orbs = 0;
-- 



