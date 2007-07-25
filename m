Date: Thu, 26 Jul 2007 01:42:45 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [RFC PATCH 5/6] firewire: fw-sbp2: add support for multiple logical
	units per target
In-Reply-To: <tkrat.4a384a827862d721@s5r6.in-berlin.de>
Message-ID: <tkrat.da1ec43685b0b9af@s5r6.in-berlin.de>
References: <tkrat.5b5d4afd766f775e@s5r6.in-berlin.de>
	<tkrat.794e8bbb5708ce25@s5r6.in-berlin.de>
	<tkrat.e500fa98795b04c4@s5r6.in-berlin.de>
	<tkrat.82323335e79ef020@s5r6.in-berlin.de>
	<tkrat.4a384a827862d721@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>

This makes multiple logical units on a single target accessible to
fw-sbp2.  Successfully tested with the IOI FWB-IDE01AB dual LU bridge.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

Perhaps I should separately allocate instances of struct sbp2_logical_unit
and append them to sbp2_target as a linked list.  Then the two config ROM
iterations sbp2_scan_unit_dir() and sbp2_scan_for_lun() could be merged.

 drivers/firewire/fw-sbp2.c |  214 ++++++++++++++++++++++++++-----------
 1 file changed, 151 insertions(+), 63 deletions(-)

Index: linux/drivers/firewire/fw-sbp2.c
===================================================================
--- linux.orig/drivers/firewire/fw-sbp2.c
+++ linux/drivers/firewire/fw-sbp2.c
@@ -101,6 +101,7 @@ struct sbp2_target {
 	unsigned workarounds;
 	int starget_id;
 
+	int lu_count;
 	struct sbp2_logical_unit lu[0];	/* must be last */
 };
 
@@ -114,7 +115,9 @@ struct sbp2_target {
 #define SBP2_DIRECTION_FROM_MEDIA	0x1
 
 /* Unit directory keys */
-#define SBP2_FIRMWARE_REVISION		0x3c
+#define SBP2_CSR_FIRMWARE_REVISION	0x3c
+#define SBP2_CSR_LOGICAL_UNIT_NUMBER	0x14
+#define SBP2_CSR_LOGICAL_UNIT_DIRECTORY	0xd4
 
 /* Flags for detected oddities and brokeness */
 #define SBP2_WORKAROUND_128K_MAX_TRANS	0x1
@@ -532,18 +535,20 @@ static int sbp2_agent_reset(struct sbp2_
 	return 0;
 }
 
-/*  FIXME: Loop over logical units */
 static void release_sbp2_device(struct kref *kref)
 {
 	struct sbp2_target *tgt = container_of(kref, struct sbp2_target, kref);
-	struct sbp2_logical_unit *lu = &tgt->lu[0];
+	struct sbp2_logical_unit *lu;
+	int i;
 
-	if (lu->sdev)
-		scsi_remove_device(lu->sdev);
+	for (i = 0, lu = tgt->lu; i < tgt->lu_count; i++, lu++) {
+		if (lu->sdev)
+			scsi_remove_device(lu->sdev);
 
-	sbp2_send_management_orb(lu, tgt->node_id, lu->generation,
-				 SBP2_LOGOUT_REQUEST, lu->login_id, NULL);
-	fw_core_remove_address_handler(&lu->address_handler);
+		sbp2_send_management_orb(lu, tgt->node_id, lu->generation,
+				SBP2_LOGOUT_REQUEST, lu->login_id, NULL);
+		fw_core_remove_address_handler(&lu->address_handler);
+	}
 	fw_notify("removed sbp2 unit %s\n", tgt->unit->device.bus_id);
 	put_device(&tgt->unit->device);
 }
@@ -636,69 +641,145 @@ static void sbp2_login(struct work_struc
 	kref_put(&lu->tgt->kref, release_sbp2_device);
 }
 
+static bool sbp2_subdir_oob(struct fw_device *dev, u32 *subdir, int recursions)
+{
+	return subdir <= dev->config_rom + 5 ||
+	       subdir >= dev->config_rom + dev->config_rom_length ||
+	       recursions > 23;  /* arbitrary limit of recursion depth */
+}
+
+static void sbp2_scan_unit_dir(struct fw_device *dev, u32 *directory,
+			       u64 *mgmt_agent_address, u32 *model,
+			       u32 *firmware_revision, int *lu_count,
+		               int recursions)
+{
+	struct fw_csr_iterator ci;
+	int key, value;
+	u32 *subdir;
+	static u64 dummy;
+
+	fw_csr_iterator_init(&ci, directory);
+	while (fw_csr_iterator_next(&ci, &key, &value)) {
+		switch (key) {
+
+		case CSR_DEPENDENT_INFO | CSR_OFFSET:
+			*mgmt_agent_address = 0xfffff0000000ULL + 4 * value;
+			break;
+
+		case CSR_MODEL:
+			*model = value;
+			break;
+
+		case SBP2_CSR_FIRMWARE_REVISION:
+			*firmware_revision = value;
+			break;
+
+		case SBP2_CSR_LOGICAL_UNIT_NUMBER:
+			++*lu_count;
+			break;
+
+		case SBP2_CSR_LOGICAL_UNIT_DIRECTORY:
+			subdir = ci.p + value;
+			if (sbp2_subdir_oob(dev, subdir, recursions))
+				fw_error("config ROM subdir out of bounds\n");
+			else
+				sbp2_scan_unit_dir(dev, subdir, &dummy,
+						   (u32 *)&dummy, (u32 *)&dummy,
+						   lu_count, recursions + 1);
+			break;
+		}
+	}
+}
+
+static int sbp2_scan_for_lun(struct fw_device *dev, u32 *directory,
+			     int this, int nth, int *entry, int recursions)
+{
+	struct fw_csr_iterator ci;
+	int key, value;
+	u32 *subdir;
+
+	fw_csr_iterator_init(&ci, directory);
+	while (fw_csr_iterator_next(&ci, &key, &value)) {
+		switch (key) {
+
+		case SBP2_CSR_LOGICAL_UNIT_NUMBER:
+			if (++this == nth) {
+				*entry = value;
+				goto out;
+			}
+			break;
+
+		case SBP2_CSR_LOGICAL_UNIT_DIRECTORY:
+			subdir = ci.p + value;
+			if (sbp2_subdir_oob(dev, subdir, recursions))
+				break;
+			this = sbp2_scan_for_lun(dev, subdir, this, nth, entry,
+						 recursions + 1);
+			if (this == nth)
+				goto out;
+			break;
+		}
+	}
+ out:
+	return this;
+}
+
 static atomic_t sbp2_starget_id = ATOMIC_INIT(-1);
 
-/* FIXME: Loop over luns here. */
 static int sbp2_probe(struct device *dev)
 {
 	struct fw_unit *unit = fw_unit(dev);
 	struct fw_device *device = fw_device(unit->device.parent);
 	struct sbp2_target *tgt;
 	struct sbp2_logical_unit *lu;
-	struct fw_csr_iterator ci;
-	int i, key, value, error;
+	int i, error, lu_count, entry;
+	u64 management_agent_address;
 	u32 model, firmware_revision;
 
+	/*
+	 * Scan unit directory to get management agent address,
+	 * firmware revison and model.  Initialize firmware_revision
+	 * and model to values that won't match anything in our table.
+	 */
+	firmware_revision = 0xff000000;
+	model             = 0xff000000;
+	lu_count          = 0;
+	sbp2_scan_unit_dir(device, unit->directory, &management_agent_address,
+			   &model, &firmware_revision, &lu_count, 0);
+
 	error = -ENOMEM;
-	tgt = kzalloc(sizeof(*tgt) + sizeof(*lu), GFP_KERNEL);
+	tgt = kzalloc(sizeof(*tgt) + lu_count * sizeof(*lu), GFP_KERNEL);
 	if (!tgt)
 		goto out_error;
 
 	unit->device.driver_data = tgt;
-	tgt->unit = unit;
 	kref_init(&tgt->kref);
-	tgt->starget_id = atomic_inc_return(&sbp2_starget_id);
-
-	lu = &tgt->lu[0];
-	lu->tgt = tgt;
-	lu->lun = 0;
-	INIT_LIST_HEAD(&lu->orb_list);
-
-	lu->address_handler.length = 0x100;
-	lu->address_handler.address_callback = sbp2_status_write;
-	lu->address_handler.callback_data = lu;
-
-	error = fw_core_add_address_handler(&lu->address_handler,
-					    &fw_high_memory_region);
-	if (error < 0)
-		goto out_free;
+	tgt->unit                     = unit;
+	tgt->management_agent_address = management_agent_address;
+	tgt->starget_id               = atomic_inc_return(&sbp2_starget_id);
+	tgt->lu_count                 = lu_count;
+
+	for (i = 0, lu = tgt->lu; i < lu_count; i++, lu++) {
+		lu->tgt = tgt;
+		INIT_LIST_HEAD(&lu->orb_list);
+
+		entry = -1;
+		sbp2_scan_for_lun(device, unit->directory, -1, i, &entry, 0);
+		lu->lun = entry & 0xffff;
+
+		lu->address_handler.length           = 0x100;
+		lu->address_handler.address_callback = sbp2_status_write;
+		lu->address_handler.callback_data    = lu;
+
+		error = fw_core_add_address_handler(&lu->address_handler,
+						    &fw_high_memory_region);
+		if (error)
+			goto out_free;
+	}
 
 	error = fw_device_enable_phys_dma(device);
-	if (error < 0)
-		goto out_remove_address_handler;
-
-	/*
-	 * Scan unit directory to get management agent address,
-	 * firmware revison and model.  Initialize firmware_revision
-	 * and model to values that wont match anything in our table.
-	 */
-	firmware_revision = 0xff000000;
-	model = 0xff000000;
-	fw_csr_iterator_init(&ci, unit->directory);
-	while (fw_csr_iterator_next(&ci, &key, &value)) {
-		switch (key) {
-		case CSR_DEPENDENT_INFO | CSR_OFFSET:
-			tgt->management_agent_address =
-				0xfffff0000000ULL + 4 * value;
-			break;
-		case SBP2_FIRMWARE_REVISION:
-			firmware_revision = value;
-			break;
-		case CSR_MODEL:
-			model = value;
-			break;
-		}
-	}
+	if (error)
+		goto out_free;
 
 	for (i = 0; i < ARRAY_SIZE(sbp2_workarounds_table); i++) {
 		if (sbp2_workarounds_table[i].firmware_revision !=
@@ -723,16 +804,20 @@ static int sbp2_probe(struct device *dev
 	 * We schedule work to do the login so we can easily reschedule retries.
 	 * Always get the ref when scheduling work.
 	 */
-	INIT_DELAYED_WORK(&lu->work, sbp2_login);
-	if (schedule_delayed_work(&lu->work, 0))
-		kref_get(&tgt->kref);
+	for (i = 0, lu = tgt->lu; i < lu_count; i++, lu++) {
+		INIT_DELAYED_WORK(&lu->work, sbp2_login);
+		if (schedule_delayed_work(&lu->work, 0))
+			kref_get(&tgt->kref);
+	}
 
 	return 0;
 
- out_remove_address_handler:
-	fw_core_remove_address_handler(&lu->address_handler);
  out_free:
+	for (i = 0, lu = tgt->lu; i < lu_count; i++, lu++)
+		if (lu->address_handler.length)
+			fw_core_remove_address_handler(&lu->address_handler);
 	kfree(tgt);
+
  out_error:
 	return error;
 }
@@ -784,17 +869,20 @@ static void sbp2_reconnect(struct work_s
 	kref_put(&lu->tgt->kref, release_sbp2_device);
 }
 
-/*  FIXME: Loop over logical units */
 static void sbp2_update(struct fw_unit *unit)
 {
 	struct fw_device *device = fw_device(unit->device.parent);
 	struct sbp2_target *tgt = unit->device.driver_data;
-	struct sbp2_logical_unit *lu = &tgt->lu[0];
+	struct sbp2_logical_unit *lu;
+	int i;
 
-	lu->retries = 0;
 	fw_device_enable_phys_dma(device);
-	if (schedule_delayed_work(&lu->work, 0))
-		kref_get(&tgt->kref);
+
+	for (i = 0, lu = tgt->lu; i < tgt->lu_count; i++, lu++) {
+		lu->retries = 0;
+		if (schedule_delayed_work(&lu->work, 0))
+			kref_get(&tgt->kref);
+	}
 }
 
 #define SBP2_UNIT_SPEC_ID_ENTRY	0x0000609e

-- 
Stefan Richter
-=====-=-=== -=== ==-=-
http://arcgraph.de/sr/




