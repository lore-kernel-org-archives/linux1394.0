Subject: [patch 2/2] drivers/char/ieee1394/*: convert to pci_register_driver
From: domen@coderock.org
Message-Id: <20050306104256.D181D1F203@trashy.coderock.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  6 02:43:32 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net, domen@coderock.org, c.lucas@ifrance.com

convert from pci_module_init to pci_register_driver

Signed-off-by: Christophe Lucas <c.lucas@ifrance.com>
Signed-off-by: Domen Puncer <domen@coderock.org>
---


 kj-domen/drivers/ieee1394/ohci1394.c |    2 +-
 kj-domen/drivers/ieee1394/pcilynx.c  |    2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff -puN drivers/ieee1394/ohci1394.c~pci_register_driver-drivers_ieee1394 drivers/ieee1394/ohci1394.c
--- kj/drivers/ieee1394/ohci1394.c~pci_register_driver-drivers_ieee1394	2005-03-05 16:12:21.000000000 +0100
+++ kj-domen/drivers/ieee1394/ohci1394.c	2005-03-05 16:12:21.000000000 +0100
@@ -3676,7 +3676,7 @@ static void __exit ohci1394_cleanup (voi
 
 static int __init ohci1394_init(void)
 {
-	return pci_module_init(&ohci1394_pci_driver);
+	return pci_register_driver(&ohci1394_pci_driver);
 }
 
 module_init(ohci1394_init);
diff -puN drivers/ieee1394/pcilynx.c~pci_register_driver-drivers_ieee1394 drivers/ieee1394/pcilynx.c
--- kj/drivers/ieee1394/pcilynx.c~pci_register_driver-drivers_ieee1394	2005-03-05 16:12:21.000000000 +0100
+++ kj-domen/drivers/ieee1394/pcilynx.c	2005-03-05 16:12:21.000000000 +0100
@@ -1938,7 +1938,7 @@ static int __init pcilynx_init(void)
         }
 #endif
 
-        ret = pci_module_init(&lynx_pci_driver);
+        ret = pci_register_driver(&lynx_pci_driver);
         if (ret < 0) {
                 PRINT_G(KERN_ERR, "PCI module init failed");
                 goto free_char_dev;
_



