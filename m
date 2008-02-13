Date: Wed, 13 Feb 2008 17:35:08 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: [PATCH] firewire: fw-sbp2: add blacklist and whitelist support
Message-ID: <20080213223508.GA16521@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I have several systems connected to the same firewire hub, which also
has my iSight, hard disks, scanner, etc plugged into it.  When I load
the firewire-sbp2 module on multiple systems (or, more often, it gets
autoloaded when I'm not paying attention), the systems fight over
which one should be logged in to the scanner and disks.  Currently
there's no way to tell the sbp2 module to not touch certain devices
because they are being used by other systems on the same FireWire bus.
Hence, this patch, which adds two new parameters: blacklist= and
whitelist=.  Each parameter takes a comma separated list of UUIDs.
Any device matching a UUID on the blacklist will be ignored by the
sbp2 module.  If a whitelist was specified, devices whose UUIDs are
not on the whitelist are ignored.

Having both a blacklist and a whitelist may be slightly overkill, but
it does allow for configuration flexibility when using a bus where I
may be adding new SBP2 devices at any time.

For future enhancement: give userspace the ability to query and change
the lists dynamically, instead of requiring the firewire-sbp2 module
be unloaded and reloaded.

The patch that logs the UUIDs of devices as they are discovered makes
using these lists much easier.


Signed-Off-By: Jay Fenlason <fenlason@redhat.com>

--- linux-2.6.24/drivers/firewire/fw-sbp2.c.prelists	2008-02-06 12:34:20.000000000 -0500
+++ linux-2.6.24/drivers/firewire/fw-sbp2.c	2008-02-06 13:28:26.000000000 -0500
@@ -111,6 +111,26 @@ MODULE_PARM_DESC(workarounds, "Work arou
 	", override internal blacklist = " __stringify(SBP2_WORKAROUND_OVERRIDE)
 	", or a combination)");
 
+static char *sbp2_param_blacklist;
+module_param_named(blacklist, sbp2_param_blacklist, charp, 0);
+MODULE_PARM_DESC(blacklist, "uuid(s) of devices to ignore");
+
+static char *sbp2_param_whitelist;
+module_param_named(whitelist, sbp2_param_whitelist, charp, 0);
+MODULE_PARM_DESC(whitelist, "uuid(s) of devices to access, ignoring all "
+		 "others");
+
+struct sbp2_uuidlist {
+    u32 config_rom_3;
+    u32 config_rom_4;
+};
+uint sbp2_num_black;
+struct sbp2_uuidlist *sbp2_black_list;
+
+uint sbp2_num_white;
+struct sbp2_uuidlist *sbp2_white_list;
+
+
 /* I don't know why the SCSI stack doesn't define something like this... */
 typedef void (*scsi_done_fn_t)(struct scsi_cmnd *);
 
@@ -1007,6 +1027,16 @@ static void sbp2_init_workarounds(struct
 
 static struct scsi_host_template scsi_driver_template;
 
+static bool is_on_list ( struct sbp2_uuidlist *l, uint num, u32 cr3, u32 cr4 )
+{
+	uint i;
+
+	for(i=0; i < num; i++ )
+		if ( l[i].config_rom_3 == cr3 && l[i].config_rom_4 == cr4 )
+			return true;
+	return false;
+}
+
 static int sbp2_probe(struct device *dev)
 {
 	struct fw_unit *unit = fw_unit(dev);
@@ -1016,6 +1046,21 @@ static int sbp2_probe(struct device *dev
 	struct Scsi_Host *shost;
 	u32 model, firmware_revision;
 
+	if(sbp2_black_list && is_on_list(sbp2_black_list, sbp2_num_black,
+					 device->config_rom[3],
+					 device->config_rom[4])) {
+		fw_notify("Device %08x%08x blacklisted\n",
+			  device->config_rom[3], device->config_rom[4]);
+		return -ENXIO;
+	}
+	if(sbp2_white_list && !is_on_list(sbp2_white_list, sbp2_num_white,
+					  device->config_rom[3],
+					  device->config_rom[4])) {
+		fw_notify("Device %08x%08x not whitelisted\n",
+			  device->config_rom[3], device->config_rom[4]);
+		return -ENXIO;
+	}
+
 	shost = scsi_host_alloc(&scsi_driver_template, sizeof(*tgt));
 	if (shost == NULL)
 		return -ENOMEM;
@@ -1496,6 +1541,38 @@ sbp2_sysfs_ieee1394_id_show(struct devic
 			lu->tgt->directory_id, lu->lun);
 }
 
+static uint parse_uuid_list(char *textlist, struct sbp2_uuidlist **listp)
+{
+
+	char *bl,*bl_end;
+	uint num_bl;
+	u64 uuid;
+	u32 cr3;
+	u32 cr4;
+
+	for(num_bl=1,bl = textlist; bl && *bl; num_bl++) {
+		uuid = simple_strtoull(bl, &bl_end, 16);
+		if(bl_end && *bl_end && *bl_end != ',')
+			fw_error("Invalid character in list paramater");
+		if(!bl_end || *bl_end != ',' )
+			break;
+		bl=bl_end+1;
+	}
+	*listp = kzalloc(num_bl*sizeof(struct sbp2_uuidlist),GFP_ATOMIC);
+	for(num_bl=0,bl = textlist; bl && *bl;) {
+		uuid = simple_strtoull(bl, &bl_end, 16);
+		cr3 = (uuid>>32)&0xFFFFFFFF;
+		cr4 = uuid&0xFFFFFFFF;
+		(*listp)[num_bl].config_rom_3 = cr3;
+		(*listp)[num_bl].config_rom_4 = cr4;
+		num_bl++;
+		if(!bl_end || *bl_end != ',' )
+			break;
+		bl=bl_end+1;
+	}
+	return num_bl;
+}
+
 static DEVICE_ATTR(ieee1394_id, S_IRUGO, sbp2_sysfs_ieee1394_id_show, NULL);
 
 static struct device_attribute *sbp2_scsi_sysfs_attrs[] = {
@@ -1534,6 +1611,12 @@ static int __init sbp2_init(void)
 	sbp2_wq = create_singlethread_workqueue(KBUILD_MODNAME);
 	if (!sbp2_wq)
 		return -ENOMEM;
+	if ( sbp2_param_blacklist ) {
+		sbp2_num_black = parse_uuid_list(sbp2_param_blacklist,&sbp2_black_list);
+	}
+	if ( sbp2_param_whitelist ) {
+		sbp2_num_white = parse_uuid_list(sbp2_param_whitelist,&sbp2_white_list);
+	}
 
 	return driver_register(&sbp2_driver.driver);
 }
@@ -1542,6 +1625,8 @@ static void __exit sbp2_cleanup(void)
 {
 	driver_unregister(&sbp2_driver.driver);
 	destroy_workqueue(sbp2_wq);
+	kfree(sbp2_black_list);
+	kfree(sbp2_white_list);
 }
 
 module_init(sbp2_init);




