From: =?utf-8?q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>
Subject: [PATCH 10/10] Provide module aliase for backwards compatibility.
Date: Mon,  7 May 2007 20:33:39 -0400
Message-Id: <11785844291987-git-send-email-krh@redhat.com>
In-Reply-To: <11785844292389-git-send-email-krh@redhat.com>
References: <11785844193341-git-send-email-krh@redhat.com>
	<11785844243307-git-send-email-krh@redhat.com>
	<11785844252147-git-send-email-krh@redhat.com>
	<11785844253359-git-send-email-krh@redhat.com>
	<1178584426258-git-send-email-krh@redhat.com>
	<11785844273627-git-send-email-krh@redhat.com>
	<1178584427321-git-send-email-krh@redhat.com>
	<11785844281912-git-send-email-krh@redhat.com>
	<11785844292389-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>, Olaf Hering <olh@suse.de>

From: Olaf Hering <olh@suse.de>

This lets existing mkinitrd scripts pick up the new storage and ohci
drivers without any changes.

Signed-off-by: Kristian Hoegsberg <krh@redhat.com>
---
 drivers/firewire/fw-ohci.c |    5 +++++
 drivers/firewire/fw-sbp2.c |    5 +++++
 2 files changed, 10 insertions(+), 0 deletions(-)

diff --git a/drivers/firewire/fw-ohci.c b/drivers/firewire/fw-ohci.c
index 7e1a4e1..7d91b7e 100644
--- a/drivers/firewire/fw-ohci.c
+++ b/drivers/firewire/fw-ohci.c
@@ -1926,6 +1926,11 @@ MODULE_AUTHOR("Kristian Hoegsberg <krh@bitplanet.net>");
 MODULE_DESCRIPTION("Driver for PCI OHCI IEEE1394 controllers");
 MODULE_LICENSE("GPL");
 
+/* Provide a module alias so root-on-sbp2 initrds don't break. */
+#ifndef CONFIG_IEEE1394_OHCI1394_MODULE
+MODULE_ALIAS("ohci1394");
+#endif
+
 static int __init fw_ohci_init(void)
 {
 	return pci_register_driver(&fw_ohci_pci_driver);
diff --git a/drivers/firewire/fw-sbp2.c b/drivers/firewire/fw-sbp2.c
index 32e961f..623e667 100644
--- a/drivers/firewire/fw-sbp2.c
+++ b/drivers/firewire/fw-sbp2.c
@@ -1181,6 +1181,11 @@ MODULE_DESCRIPTION("SCSI over IEEE1394");
 MODULE_LICENSE("GPL");
 MODULE_DEVICE_TABLE(ieee1394, sbp2_id_table);
 
+/* Provide a module alias so root-on-sbp2 initrds don't break. */
+#ifndef CONFIG_IEEE1394_SBP2_MODULE
+MODULE_ALIAS("sbp2");
+#endif
+
 static int __init sbp2_init(void)
 {
 	return driver_register(&sbp2_driver.driver);
-- 
1.5.0.6




