From: Olaf Hering <olh@suse.de>
Subject: Re: sysfs block device path points to legacy
Message-ID: <20040129171203.GA27009@suse.de>
References: <20031206214631.GA8736@suse.de> <20031207011919.GD586@phunnypharm.org> <20040102162933.GA31417@suse.de> <20040105163622.GZ5570@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20040105163622.GZ5570@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 30 16:09:51 2004
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

 On Mon, Jan 05, Ben Collins wrote:

> On Fri, Jan 02, 2004 at 05:29:33PM +0100, Olaf Hering wrote:
> >  On Sat, Dec 06, Ben Collins wrote:
> > 
> > > On Sat, Dec 06, 2003 at 10:46:31PM +0100, Olaf Hering wrote:
> > > > Hello,
> > > > 
> > > > should the sbp2 device symlink point to the real pci device instead of legacy?
> > > > Using the svn repo doesnt change that.
> > > 
> > > All I do is make the pci device the ohci1394's parent (pdev->dev). Not
> > > really sure what it causes it to look this way, but that seems to be
> > > beyond my control.
> > 
> > The reason for this 'orphaned' scsi host is the second arg to
> > scsi_add_host() in sbp2_add_host(). I havent look closer, but it seems
> > that there is no clean way to get from the kernel block device name to
> > the GUID.
> 
> Do you think we could use the unit-directory's device as the second arg?

this creates the sysfs file in /sys/block/sd*/device/ieee1394_sbp2_guid

Now someone has to fill in some useful content, and rename the file to
something else.


--- ieee1394/trunk/sbp2.c	2003-12-04 08:13:42.000000000 +0100
+++ drivers/ieee1394/sbp2.c	2004-01-29 18:00:39.839857424 +0100
@@ -2837,6 +2849,30 @@ static const char *sbp2scsi_info (struct
         return "SCSI emulation for IEEE-1394 SBP-2 Devices";
 }
 
+static ssize_t
+sbp2_sysfs_ieee1394_guid_show(struct device *dev, char *buf)
+{
+	struct scsi_device *sdev;
+
+	printk("%s(%u) d %p p %p\n",__FUNCTION__,__LINE__, dev, buf);
+	sdev = to_scsi_device(dev);
+	printk("%s(%u) sdev %p\n",__FUNCTION__,__LINE__, sdev);
+	if (sdev)
+		printk("%s(%u) sdev->hostdata %p\n",__FUNCTION__,__LINE__, sdev->hostdata);
+#if 0
+	return sprintf(buf, "0x%016llx\n", unit->port->wwpn);
+#else
+	return 0;
+#endif
+}
+
+static DEVICE_ATTR(ieee1394_sbp2_guid, S_IRUGO, sbp2_sysfs_ieee1394_guid_show, NULL);
+
+static struct device_attribute *sbp2_sysfs_sdev_attrs[] = {
+	&dev_attr_ieee1394_sbp2_guid,
+	NULL
+};
+
 MODULE_AUTHOR("Ben Collins <bcollins@debian.org>");
 MODULE_DESCRIPTION("IEEE-1394 SBP-2 protocol driver");
 MODULE_SUPPORTED_DEVICE(SBP2_DEVICE_NAME);
@@ -2859,6 +2895,7 @@ static Scsi_Host_Template scsi_driver_te
 	.cmd_per_lun =			SBP2_MAX_CMDS_PER_LUN,
 	.can_queue = 			SBP2_MAX_SCSI_QUEUE,
 	.emulated =			1,
+	.sdev_attrs =			sbp2_sysfs_sdev_attrs,
 };
 
 static int sbp2_module_init(void)
-- 
USB is for mice, FireWire is for men!

sUse lINUX ag, nÜRNBERG



