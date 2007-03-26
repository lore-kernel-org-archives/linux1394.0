From: =?utf-8?q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>
Subject: [PATCH] firewire: Don't use device_type 'attrs' attribute list field.
Date: Mon, 26 Mar 2007 19:08:42 -0400
Message-Id: <11749505221030-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Greg KH <greg@kroah.com>, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>, Kay Sievers <kay.sievers@vrfy.org>

This API is in flux and looks to be growing more awkward
to be worth the trouble.  Just fold the few custom attributes
into the existing device attributes mechanism.

Signed-off-by: Kristian HÃ¸gsberg <krh@redhat.com>
---

Gah, arrays of groups of arrays of pointers to attributes.  That's just too
awkward, and besides, what I really would like to see in the device model
is some way to conditionally add attributes.  In the firewire case, a
firewire unit (roughly the same as a USB interface), exposes a subset of
attributes from a fixed list.  The subset is different from device to
device depending on how the vendor implemented it.

Using attribute groups, I'm forced to expose all attributes, regardless of
which ones the unit actually exposes.  What I have now is a custom function
to add attributes that call the .show function and only adds the attribute
if .show returns >= 0.

Stefan, we can just add this to the linux1394 tree as is, it doesn't rely on
any changes not in Linus' tree.

cheers,
Kristian

 drivers/firewire/fw-device.c |  119 ++++++++++++++++++++++--------------------
 1 files changed, 62 insertions(+), 57 deletions(-)

diff --git a/drivers/firewire/fw-device.c b/drivers/firewire/fw-device.c
index 2bf86aa..808f284 100644
--- a/drivers/firewire/fw-device.c
+++ b/drivers/firewire/fw-device.c
@@ -216,8 +216,7 @@ show_immediate(struct device *dev, struct device_attribute *dattr, char *buf)
 	fw_csr_iterator_init(&ci, dir);
 	while (fw_csr_iterator_next(&ci, &key, &value))
 		if (attr->key == key)
-			return snprintf(buf, buf ? PAGE_SIZE : 0,
-					"0x%06x\n", value);
+			return snprintf(buf, PAGE_SIZE, "0x%06x\n", value);
 
 	return -ENOENT;
 }
@@ -259,9 +258,6 @@ show_text_leaf(struct device *dev, struct device_attribute *dattr, char *buf)
 		/* Unknown encoding. */
 		return -ENOENT;
 
-	if (buf == NULL)
-		return length * 4;
-
 	b = buf;
 	end = &block[length + 1];
 	for (p = &block[3]; p < end; p++, b += 4)
@@ -277,46 +273,6 @@ show_text_leaf(struct device *dev, struct device_attribute *dattr, char *buf)
 #define TEXT_LEAF_ATTR(name, key)				\
 	{ __ATTR(name, S_IRUGO, show_text_leaf, NULL), key }
 
-static struct config_rom_attribute config_rom_attributes[] = {
-	IMMEDIATE_ATTR(vendor, CSR_VENDOR),
-	IMMEDIATE_ATTR(hardware_version, CSR_HARDWARE_VERSION),
-	IMMEDIATE_ATTR(specifier_id, CSR_SPECIFIER_ID),
-	IMMEDIATE_ATTR(version, CSR_VERSION),
-	IMMEDIATE_ATTR(model, CSR_MODEL),
-	TEXT_LEAF_ATTR(vendor_name, CSR_VENDOR),
-	TEXT_LEAF_ATTR(model_name, CSR_MODEL),
-	TEXT_LEAF_ATTR(hardware_version_name, CSR_HARDWARE_VERSION),
-};
-
-static void
-remove_config_rom_attributes(struct device *dev)
-{
-	int i;
-
-	for (i = 0; i < ARRAY_SIZE(config_rom_attributes); i++)
-		device_remove_file(dev, &config_rom_attributes[i].attr);
-}
-
-static int
-add_config_rom_attributes(struct device *dev)
-{
-	struct device_attribute *attr;
-	int i, err = 0;
-
-	for (i = 0; i < ARRAY_SIZE(config_rom_attributes); i++) {
-		attr = &config_rom_attributes[i].attr;
-		if (attr->show(dev, attr, NULL) < 0)
-			continue;
-		err = device_create_file(dev, attr);
-		if (err < 0) {
-			remove_config_rom_attributes(dev);
-			break;
-		}
-	}
-
-	return err;
-}
-
 static ssize_t
 modalias_show(struct device *dev,
 	      struct device_attribute *attr, char *buf)
@@ -324,6 +280,9 @@ modalias_show(struct device *dev,
 	struct fw_unit *unit = fw_unit(dev);
 	int length;
 
+	if (!is_fw_unit(dev))
+		return -ENOENT;
+
 	length = get_modalias(unit, buf, PAGE_SIZE);
 	strcpy(buf + length, "\n");
 
@@ -337,21 +296,21 @@ rom_index_show(struct device *dev,
 	struct fw_device *device = fw_device(dev->parent);
 	struct fw_unit *unit = fw_unit(dev);
 
+	if (!is_fw_unit(dev))
+		return -ENOENT;
+
 	return snprintf(buf, PAGE_SIZE, "%d\n",
 			(int)(unit->directory - device->config_rom));
 }
 
-static struct device_attribute fw_unit_attributes[] = {
-	__ATTR_RO(modalias),
-	__ATTR_RO(rom_index),
-	__ATTR_NULL,
-};
-
 static ssize_t
 config_rom_show(struct device *dev, struct device_attribute *attr, char *buf)
 {
 	struct fw_device *device = fw_device(dev);
 
+	if (is_fw_unit(dev))
+		return -ENOENT;
+
 	memcpy(buf, device->config_rom, device->config_rom_length * 4);
 
 	return device->config_rom_length * 4;
@@ -363,17 +322,65 @@ guid_show(struct device *dev, struct device_attribute *attr, char *buf)
 	struct fw_device *device = fw_device(dev);
 	u64 guid;
 
+	if (is_fw_unit(dev))
+		return -ENOENT;
+
 	guid = ((u64)device->config_rom[3] << 32) | device->config_rom[4];
 
 	return snprintf(buf, PAGE_SIZE, "0x%016llx\n", guid);
 }
 
-static struct device_attribute fw_device_attributes[] = {
-	__ATTR_RO(config_rom),
-	__ATTR_RO(guid),
-	__ATTR_NULL,
+static struct config_rom_attribute config_rom_attributes[] = {
+	IMMEDIATE_ATTR(vendor, CSR_VENDOR),
+	IMMEDIATE_ATTR(hardware_version, CSR_HARDWARE_VERSION),
+	IMMEDIATE_ATTR(specifier_id, CSR_SPECIFIER_ID),
+	IMMEDIATE_ATTR(version, CSR_VERSION),
+	IMMEDIATE_ATTR(model, CSR_MODEL),
+	TEXT_LEAF_ATTR(vendor_name, CSR_VENDOR),
+	TEXT_LEAF_ATTR(model_name, CSR_MODEL),
+	TEXT_LEAF_ATTR(hardware_version_name, CSR_HARDWARE_VERSION),
+	{ __ATTR_RO(modalias) },
+	{ __ATTR_RO(rom_index) },
+	{ __ATTR_RO(config_rom) },
+	{ __ATTR_RO(guid) },
 };
 
+static void
+remove_config_rom_attributes(struct device *dev)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(config_rom_attributes); i++)
+		device_remove_file(dev, &config_rom_attributes[i].attr);
+}
+
+static int
+add_config_rom_attributes(struct device *dev)
+{
+	struct device_attribute *attr;
+	int i, err = 0;
+	void *buffer;
+
+	buffer = (void *) __get_free_page(GFP_KERNEL);
+	if (buffer == NULL)
+		return -ENOMEM;
+
+	for (i = 0; i < ARRAY_SIZE(config_rom_attributes); i++) {
+		attr = &config_rom_attributes[i].attr;
+		if (attr->show(dev, attr, buffer) < 0)
+			continue;
+		err = device_create_file(dev, attr);
+		if (err < 0) {
+			remove_config_rom_attributes(dev);
+			break;
+		}
+	}
+
+	free_page((unsigned long)buffer);
+
+	return err;
+}
+
 struct read_quadlet_callback_data {
 	struct completion done;
 	int rcode;
@@ -497,7 +504,6 @@ static void fw_unit_release(struct device *dev)
 }
 
 static struct device_type fw_unit_type = {
-	.attrs		= fw_unit_attributes,
 	.uevent		= fw_unit_uevent,
 	.release	= fw_unit_release,
 };
@@ -591,7 +597,6 @@ static void fw_device_shutdown(struct work_struct *work)
 }
 
 static struct device_type fw_device_type = {
-	.attrs		= fw_device_attributes,
 	.release	= fw_device_release,
 };
 
-- 
1.5.0.5




