Date: Sat, 8 Mar 2008 19:25:03 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] firewire: some more giving-up-on-config-rom diagnosis
Message-ID: <tkrat.a5a0e98a441b28ff@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Adds a goofy routine to dump the configuration ROM as far as it could be
read, if fw-core failed to get it all.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

We may want to reduce it to printing
  - any encountered Extended ROM keys,
  - the number of quadlets that were successfully read
    (in the last attempt, or in the most successfull attempt?),
  - the return code of the last attempt
before submitting to mainline.

 drivers/firewire/fw-device.c |  126 ++++++++++++++++++++++-------------
 drivers/firewire/fw-device.h |    1 
 2 files changed, 82 insertions(+), 45 deletions(-)

Index: linux/drivers/firewire/fw-device.c
===================================================================
--- linux.orig/drivers/firewire/fw-device.c
+++ linux/drivers/firewire/fw-device.c
@@ -18,6 +18,7 @@
  * Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.
  */
 
+#include <linux/bitops.h>
 #include <linux/module.h>
 #include <linux/wait.h>
 #include <linux/errno.h>
@@ -422,8 +423,12 @@ read_rom(struct fw_device *device, int g
 	return callback_data.rcode;
 }
 
-#define READ_BIB_ROM_SIZE	256
-#define READ_BIB_STACK_SIZE	16
+#define MAX_CONFIG_ROM_SIZE ((CSR_CONFIG_ROM_END - CSR_CONFIG_ROM) / 4)
+
+struct config_rom_image {
+	u32 rom[MAX_CONFIG_ROM_SIZE];
+	DECLARE_BITMAP(read, MAX_CONFIG_ROM_SIZE);
+};
 
 /*
  * Read the bus info block, perform a speed probe, and read all of the rest of
@@ -432,35 +437,36 @@ read_rom(struct fw_device *device, int g
  * It's better to start all over in this case because the node from which we
  * are reading the ROM may have changed the ROM during the reset.
  */
-static int read_bus_info_block(struct fw_device *device, int generation)
+static int read_bus_info_block(struct fw_device *device, int generation,
+			       struct config_rom_image *rom_img)
 {
-	u32 *rom, *stack, *old_rom, *new_rom;
+	u32 *rom, *old_rom, *new_rom;
+	u32 stack[16];
 	u32 sp, key;
-	int i, end, length, ret = -1;
+	int i, end, length, ret;
 
-	rom = kmalloc(sizeof(*rom) * READ_BIB_ROM_SIZE +
-		      sizeof(*stack) * READ_BIB_STACK_SIZE, GFP_KERNEL);
-	if (rom == NULL)
+	if (rom_img == NULL)
 		return -ENOMEM;
-
-	stack = &rom[READ_BIB_ROM_SIZE];
+	rom = rom_img->rom;
 
 	device->max_speed = SCODE_100;
 
 	/* First read the bus info block. */
 	for (i = 0; i < 5; i++) {
-		if (read_rom(device, generation, i, &rom[i]) != RCODE_COMPLETE)
-			goto out;
+		ret = read_rom(device, generation, i, &rom[i]);
+		if (ret != RCODE_COMPLETE)
+			return ret;
+		__set_bit(i, rom_img->read);
 		/*
 		 * As per IEEE1212 7.2, during power-up, devices can
 		 * reply with a 0 for the first quadlet of the config
-		 * rom to indicate that they are booting (for example,
+		 * ROM to indicate that they are booting (for example,
 		 * if the firmware is on the disk of a external
 		 * harddisk).  In that case we just fail, and the
 		 * retry mechanism will try again later.
 		 */
 		if (i == 0 && rom[i] == 0)
-			goto out;
+			return -EAGAIN;
 	}
 
 	device->max_speed = device->node->max_speed;
@@ -484,15 +490,17 @@ static int read_bus_info_block(struct fw
 			device->max_speed = device->card->link_speed;
 
 		while (device->max_speed > SCODE_100) {
-			if (read_rom(device, generation, 0, &dummy) ==
-			    RCODE_COMPLETE)
+			ret = read_rom(device, generation, 0, &dummy);
+			if (ret == RCODE_COMPLETE)
 				break;
+			if (ret == RCODE_GENERATION)
+				return ret;
 			device->max_speed--;
 		}
 	}
 
 	/*
-	 * Now parse the config rom.  The config rom is a recursive
+	 * Now parse the config ROM.  The config ROM is a recursive
 	 * directory structure so we parse it using a stack of
 	 * references to the blocks that make up the structure.  We
 	 * push a reference to the root directory on the stack to
@@ -504,44 +512,49 @@ static int read_bus_info_block(struct fw
 	while (sp > 0) {
 		/*
 		 * Pop the next block reference of the stack.  The
-		 * lower 24 bits is the offset into the config rom,
+		 * lower 24 bits is the offset into the config ROM,
 		 * the upper 8 bits are the type of the reference the
 		 * block.
 		 */
 		key = stack[--sp];
 		i = key & 0xffffff;
-		if (i >= READ_BIB_ROM_SIZE)
+		if (i >= MAX_CONFIG_ROM_SIZE) {
 			/*
 			 * The reference points outside the standard
-			 * config rom area, something's fishy.
+			 * config ROM area.
 			 */
-			goto out;
-
+			if (key >> 24 == (CSR_EXTENDED_ROM | CSR_LEAF))
+				fw_error("Extended ROM not supported\n");
+			return -EINVAL;
+		}
 		/* Read header quadlet for the block to get the length. */
-		if (read_rom(device, generation, i, &rom[i]) != RCODE_COMPLETE)
-			goto out;
+		ret = read_rom(device, generation, i, &rom[i]);
+		if (ret != RCODE_COMPLETE)
+			return ret;
+		__set_bit(i, rom_img->read);
 		end = i + (rom[i] >> 16) + 1;
 		i++;
-		if (end > READ_BIB_ROM_SIZE)
+		if (end > MAX_CONFIG_ROM_SIZE) {
 			/*
 			 * This block extends outside standard config
 			 * area (and the array we're reading it
 			 * into).  That's broken, so ignore this
 			 * device.
 			 */
-			goto out;
-
+			return -EINVAL;
+		}
 		/*
 		 * Now read in the block.  If this is a directory
 		 * block, check the entries as we read them to see if
 		 * it references another block, and push it in that case.
 		 */
 		while (i < end) {
-			if (read_rom(device, generation, i, &rom[i]) !=
-			    RCODE_COMPLETE)
-				goto out;
+			ret = read_rom(device, generation, i, &rom[i]);
+			if (ret != RCODE_COMPLETE)
+				return ret;
+			__set_bit(i, rom_img->read);
 			if ((key >> 30) == 3 && (rom[i] >> 30) > 1 &&
-			    sp < READ_BIB_STACK_SIZE)
+			    sp < ARRAY_SIZE(stack))
 				stack[sp++] = i + rom[i];
 			i++;
 		}
@@ -552,7 +565,7 @@ static int read_bus_info_block(struct fw
 	old_rom = device->config_rom;
 	new_rom = kmemdup(rom, length * 4, GFP_KERNEL);
 	if (new_rom == NULL)
-		goto out;
+		return -ENOMEM;
 
 	down_write(&fw_device_rwsem);
 	device->config_rom = new_rom;
@@ -560,14 +573,25 @@ static int read_bus_info_block(struct fw
 	up_write(&fw_device_rwsem);
 
 	kfree(old_rom);
-	ret = 0;
 	device->cmc = rom[2] & 1 << 30;
- out:
-	kfree(rom);
 
-	return ret;
+	return 0;
+}
+
+static void dump_config_rom(struct config_rom_image *rom_img)
+{
+	int i;
+
+	if (rom_img == NULL || !test_bit(0, rom_img->read))
+		return;
+
+	fw_notify("config ROM read so far:\n");
+	for_each_bit(i, rom_img->read, MAX_CONFIG_ROM_SIZE)
+		printk(KERN_NOTICE "%x: %08x\n",
+		       CSR_CONFIG_ROM + i * 4, rom_img->rom[i]);
 }
 
+
 static void fw_unit_release(struct device *dev)
 {
 	struct fw_unit *unit = fw_unit(dev);
@@ -697,27 +721,32 @@ static void fw_device_init(struct work_s
 {
 	struct fw_device *device =
 		container_of(work, struct fw_device, work.work);
+	struct config_rom_image *rom_img;
 	int minor, err;
 
+	rom_img = kzalloc(sizeof(*rom_img), GFP_KERNEL);
+
 	/*
 	 * All failure paths here set node->data to NULL, so that we
 	 * don't try to do device_for_each_child() on a kfree()'d
 	 * device.
 	 */
 
-	if (read_bus_info_block(device, device->generation) < 0) {
+	err = read_bus_info_block(device, device->generation, rom_img);
+	if (err) {
 		if (device->config_rom_retries < MAX_RETRIES &&
 		    atomic_read(&device->state) == FW_DEVICE_INITIALIZING) {
 			device->config_rom_retries++;
 			schedule_delayed_work(&device->work, RETRY_DELAY);
 		} else {
-			fw_notify("giving up on config rom for node id %x\n",
-				  device->node_id);
+			fw_notify("giving up on config ROM for node id %x "
+				  "(returned %d)\n", device->node_id, err);
+			dump_config_rom(rom_img);
 			if (device->node == device->card->root_node)
 				schedule_delayed_work(&device->card->work, 0);
 			fw_device_release(&device->device);
 		}
-		return;
+		goto out;
 	}
 
 	err = -ENOMEM;
@@ -786,7 +815,7 @@ static void fw_device_init(struct work_s
 	if (device->node == device->card->root_node)
 		schedule_delayed_work(&device->card->work, 0);
 
-	return;
+	goto out;
 
  error_with_cdev:
 	down_write(&fw_device_rwsem);
@@ -796,6 +825,8 @@ static void fw_device_init(struct work_s
 	fw_device_put(device);		/* fw_device_idr's reference */
 
 	put_device(&device->device);	/* our reference */
+ out:
+	kfree(rom_img);
 }
 
 static int update_unit(struct device *dev, void *data)
@@ -854,6 +885,7 @@ static void fw_device_refresh(struct wor
 		container_of(work, struct fw_device, work.work);
 	struct fw_card *card = device->card;
 	int node_id = device->node_id;
+	struct config_rom_image *rom_img = NULL;
 
 	switch (reread_bus_info_block(device, device->generation)) {
 	case REREAD_BIB_ERROR:
@@ -890,13 +922,15 @@ static void fw_device_refresh(struct wor
 	 */
 	device_for_each_child(&device->device, NULL, shutdown_unit);
 
-	if (read_bus_info_block(device, device->generation) < 0) {
+	rom_img = kzalloc(sizeof(*rom_img), GFP_KERNEL);
+
+	if (read_bus_info_block(device, device->generation, rom_img) != 0) {
 		if (device->config_rom_retries < MAX_RETRIES &&
 		    atomic_read(&device->state) == FW_DEVICE_INITIALIZING) {
 			device->config_rom_retries++;
 			schedule_delayed_work(&device->work, RETRY_DELAY);
 
-			return;
+			goto out;
 		}
 		goto give_up;
 	}
@@ -910,16 +944,18 @@ static void fw_device_refresh(struct wor
 
 	fw_notify("refreshed device %s\n", device->device.bus_id);
 	device->config_rom_retries = 0;
-	goto out;
+	goto out_bm;
 
  give_up:
 	fw_notify("giving up on refresh of device %s\n", device->device.bus_id);
  gone:
 	atomic_set(&device->state, FW_DEVICE_SHUTDOWN);
 	fw_device_shutdown(work);
- out:
+ out_bm:
 	if (node_id == card->root_node->node_id)
 		schedule_delayed_work(&card->work, 0);
+ out:
+	kfree(rom_img);
 }
 
 void fw_node_event(struct fw_card *card, struct fw_node *node, int event)
Index: linux/drivers/firewire/fw-device.h
===================================================================
--- linux.orig/drivers/firewire/fw-device.h
+++ linux/drivers/firewire/fw-device.h
@@ -142,6 +142,7 @@ static inline void fw_unit_put(struct fw
 #define CSR_DEPENDENT_INFO	0x14
 #define CSR_MODEL		0x17
 #define CSR_INSTANCE		0x18
+#define CSR_EXTENDED_ROM	0x1b
 #define CSR_DIRECTORY_ID	0x20
 
 struct fw_csr_iterator {

-- 
Stefan Richter
-=====-==--- --== -=---
http://arcgraph.de/sr/




