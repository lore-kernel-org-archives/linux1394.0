Message-Id: <200507091144.j69Bisrv032299@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
Subject: [PATCH] enable ohci1394_pci_suspend/resume on all PPC macs (patch
 taken from 2.6.13-rc2)
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 04:46:06 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Warning: I am not able to prove correctness of the patch.

- - - - - - - - - - - - 8< - - - - - - - - - - - -

Replace CONFIG_PMAC_PBOOK by CONFIG_PPC_PMAC/ in ohci1394's suspend
and resume callbacks. Patch taken from linux-2.6.13-rc2. Original
author of the patch is not known to me.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>


Index: trunk/ohci1394.c
===================================================================
--- trunk/ohci1394.c	(revision 1297)
+++ trunk/ohci1394.c	(working copy)
@@ -3540,8 +3540,8 @@
 
 static int ohci1394_pci_resume (struct pci_dev *pdev)
 {
-#ifdef CONFIG_PMAC_PBOOK
-	{
+#ifdef CONFIG_PPC_PMAC
+	if (_machine == _MACH_Pmac) {
 		struct device_node *of_node;
 
 		/* Re-enable 1394 */
@@ -3549,7 +3549,7 @@
 		if (of_node)
 			pmac_call_feature (PMAC_FTR_1394_ENABLE, of_node, 0, 1);
 	}
-#endif
+#endif /* CONFIG_PPC_PMAC */
 
 	pci_enable_device(pdev);
 
@@ -3559,8 +3559,8 @@
 
 static int ohci1394_pci_suspend (struct pci_dev *pdev, pm_message_t state)
 {
-#ifdef CONFIG_PMAC_PBOOK
-	{
+#ifdef CONFIG_PPC_PMAC
+	if (_machine == _MACH_Pmac) {
 		struct device_node *of_node;
 
 		/* Disable 1394 */




