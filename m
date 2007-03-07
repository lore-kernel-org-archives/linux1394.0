From: =?utf-8?q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>
Subject: [PATCH 11/21] Add rom_index attribute for unit sysfs directories.
Date: Wed,  7 Mar 2007 12:12:46 -0500
Message-Id: <11732875863605-git-send-email-krh@redhat.com>
In-Reply-To: <11732875863740-git-send-email-krh@redhat.com>
References: <11732875761237-git-send-email-krh@redhat.com>
	<1173287581548-git-send-email-krh@redhat.com>
	<117328758213-git-send-email-krh@redhat.com>
	<1173287583255-git-send-email-krh@redhat.com>
	<1173287583305-git-send-email-krh@redhat.com>
	<11732875841818-git-send-email-krh@redhat.com>
	<11732875843767-git-send-email-krh@redhat.com>
	<11732875851701-git-send-email-krh@redhat.com>
	<11732875851991-git-send-email-krh@redhat.com>
	<11732875863740-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>


Signed-off-by: Kristian HÃ¸gsberg <krh@redhat.com>
---
 drivers/firewire/fw-device.c |   21 +++++++++++++++++++++
 1 files changed, 21 insertions(+), 0 deletions(-)

diff --git a/drivers/firewire/fw-device.c b/drivers/firewire/fw-device.c
index b24090a..4ade867 100644
--- a/drivers/firewire/fw-device.c
+++ b/drivers/firewire/fw-device.c
@@ -230,6 +230,22 @@ static struct device_attribute config_rom_attribute = {
 	.show = show_config_rom_attribute,
 };
 
+static ssize_t
+show_rom_index_attribute(struct device *dev,
+			 struct device_attribute *attr, char *buf)
+{
+	struct fw_device *device = fw_device(dev->parent);
+	struct fw_unit *unit = fw_unit(dev);
+
+	return snprintf(buf, PAGE_SIZE, "%d\n",
+			unit->directory - device->config_rom);
+}
+
+static struct device_attribute rom_index_attribute = {
+	.attr = { .name = "rom_index", .mode = S_IRUGO, },
+	.show = show_rom_index_attribute,
+};
+
 struct read_quadlet_callback_data {
 	struct completion done;
 	int rcode;
@@ -393,6 +409,11 @@ static void create_units(struct fw_device *device)
 			device_unregister(&unit->device);
 			kfree(unit);
 		}
+
+		if (device_create_file(&unit->device, &rom_index_attribute) < 0) {
+			device_unregister(&unit->device);
+			kfree(unit);
+		}
 	}
 }
 
-- 
1.4.4.2




