Date: Mon, 13 Nov 2006 18:50:14 +0100 (MET)
From: Olaf Hering <olaf@aepfle.de>
Subject: [PATCH] provide /sys/bus/ieee1394/drivers/*/module symlinks
Message-ID: <20061113171114.GA14786@aepfle.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Create /sys/bus/ieee1394/drivers/*/module symlinks
This gives config tools a hint about what drivers to load.
It finally fixes root on firewire drive installations.
https://bugzilla.novell.com/show_bug.cgi?id=220224

Signed-off-by: Olaf Hering <olaf@aepfle.de>

---
 drivers/ieee1394/dv1394.c    |    1 +
 drivers/ieee1394/eth1394.c   |    1 +
 drivers/ieee1394/raw1394.c   |    1 +
 drivers/ieee1394/sbp2.c      |    1 +
 drivers/ieee1394/video1394.c |    1 +
 5 files changed, 5 insertions(+)

Index: linux-2.6.18/drivers/ieee1394/dv1394.c
===================================================================
--- linux-2.6.18.orig/drivers/ieee1394/dv1394.c
+++ linux-2.6.18/drivers/ieee1394/dv1394.c
@@ -2190,6 +2190,7 @@ static struct hpsb_protocol_driver dv139
 	.name		= "DV/1394 Driver",
 	.id_table	= dv1394_id_table,
 	.driver         = {
+		.owner	= THIS_MODULE,
 		.name	= "dv1394",
 		.bus	= &ieee1394_bus_type,
 	},
Index: linux-2.6.18/drivers/ieee1394/eth1394.c
===================================================================
--- linux-2.6.18.orig/drivers/ieee1394/eth1394.c
+++ linux-2.6.18/drivers/ieee1394/eth1394.c
@@ -477,6 +477,7 @@ static struct hpsb_protocol_driver eth13
 	.id_table	= eth1394_id_table,
 	.update		= eth1394_update,
 	.driver		= {
+		.owner		= THIS_MODULE,
 		.name		= ETH1394_DRIVER_NAME,
 		.bus		= &ieee1394_bus_type,
 		.probe		= eth1394_probe,
Index: linux-2.6.18/drivers/ieee1394/raw1394.c
===================================================================
--- linux-2.6.18.orig/drivers/ieee1394/raw1394.c
+++ linux-2.6.18/drivers/ieee1394/raw1394.c
@@ -2951,6 +2951,7 @@ static struct hpsb_protocol_driver raw13
 	.name = "raw1394 Driver",
 	.id_table = raw1394_id_table,
 	.driver = {
+		   .owner = THIS_MODULE,
 		   .name = "raw1394",
 		   .bus = &ieee1394_bus_type,
 		   },
Index: linux-2.6.18/drivers/ieee1394/sbp2.c
===================================================================
--- linux-2.6.18.orig/drivers/ieee1394/sbp2.c
+++ linux-2.6.18/drivers/ieee1394/sbp2.c
@@ -288,6 +288,7 @@ static struct hpsb_protocol_driver sbp2_
 	.id_table	= sbp2_id_table,
 	.update		= sbp2_update,
 	.driver		= {
+		.owner		= THIS_MODULE,
 		.name		= SBP2_DEVICE_NAME,
 		.bus		= &ieee1394_bus_type,
 		.probe		= sbp2_probe,
Index: linux-2.6.18/drivers/ieee1394/video1394.c
===================================================================
--- linux-2.6.18.orig/drivers/ieee1394/video1394.c
+++ linux-2.6.18/drivers/ieee1394/video1394.c
@@ -1291,6 +1291,7 @@ static struct hpsb_protocol_driver video
 	.name		= "1394 Digital Camera Driver",
 	.id_table	= video1394_id_table,
 	.driver		= {
+		.owner	= THIS_MODULE,
 		.name	= VIDEO1394_DRIVER_NAME,
 		.bus	= &ieee1394_bus_type,
 	},



