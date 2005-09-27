Message-Id: <200509272018.j8RKIB57019955@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 2.6.14-rc2-mm1+1394updates 1/3] [TRIVIAL] sbp2 merges:
 added comment
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 27 13:19:38 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: scjody@modernduck.com, bcollins@debian.org

sbp2: Trivial addition of a comment. Left over from diverging -Wundef fixes.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
Signed-off-by: Ben Collins <bcollins@debian.org>

diff -pru linux-2.6.14-rc2-mm1+1394updates/drivers/ieee1394.orig/sbp2.c linux-2.6.14-rc2-mm1+1394updates/drivers/ieee1394/sbp2.c
--- linux-2.6.14-rc2-mm1+1394updates/drivers/ieee1394.orig/sbp2.c	2005-09-27 21:22:36.000000000 +0200
+++ linux-2.6.14-rc2-mm1+1394updates/drivers/ieee1394/sbp2.c	2005-09-27 21:46:19.000000000 +0200
@@ -169,6 +169,7 @@ MODULE_DEVICE_TABLE(ieee1394, sbp2_id_ta
 
 /*
  * Debug levels, configured via kernel config, or enable here.
+ * 0 = no debugging, 1 = verbose log, 2 = excessive debug log
  */
 
 #define CONFIG_IEEE1394_SBP2_DEBUG 0




