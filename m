Subject: non-working hack for sbp2 logout (ipod)
From: "Jeffrey W. Baker" <jwbaker@acm.org>
Message-Id: <1082581561.2827.5.camel@heat>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 21 14:07:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I horked this up to allow me to log out of my ipod without a modular
SBP2.  This is desirable as the ipod will keep spinning as long as the
host is logged in.

The patch doesn't work, it OOPSes.  But I got tired of playing with it
and maybe someone on this list will take it from here.

Cheers,
jwb

--- sbp2.c.orig 2004-04-21 12:54:03.000000000 -0700
+++ sbp2.c      2004-04-21 13:49:18.000000000 -0700
@@ -169,7 +169,7 @@
 /* #define CONFIG_IEEE1394_SBP2_DEBUG_ORBS */
 /* #define CONFIG_IEEE1394_SBP2_DEBUG_DMA */
 /* #define CONFIG_IEEE1394_SBP2_DEBUG 1 */
-/* #define CONFIG_IEEE1394_SBP2_DEBUG 2 */
+#define CONFIG_IEEE1394_SBP2_DEBUG 2
 /* #define CONFIG_IEEE1394_SBP2_PACKET_DUMP */
                                                                                                                                               
 #ifdef CONFIG_IEEE1394_SBP2_DEBUG_ORBS
@@ -2770,8 +2770,34 @@
 }
 static DEVICE_ATTR(ieee1394_id, S_IRUGO, sbp2_sysfs_ieee1394_id_show, NULL);
                                                                                                                                               
+static ssize_t sbp2_sysfs_get_logout(struct device *dev, char *buf)
+{
+       return sprintf(buf, "You can logout of an sbp2 device by "
+                       "writing a 1 to this file\n");
+}
+
+static ssize_t sbp2_sysfs_set_logout(struct device *dev, const char *buf, size_t count)
+{
+       struct unit_directory *ud;
+       struct scsi_id_instance_data *scsi_id;
+       int state = simple_strtoul(buf, NULL, 10);
+
+       ud = container_of(dev, struct unit_directory, device);
+       scsi_id = ud->device.driver_data;
+
+       if (state == 1) {
+               down_write(&dev->bus->subsys.rwsem);
+               sbp2_logout_device(scsi_id);
+               up_write(&dev->bus->subsys.rwsem);
+       }
+
+       return count;
+}
+static DEVICE_ATTR(logout, S_IWUSR | S_IRUGO, sbp2_sysfs_get_logout, sbp2_sysfs_set_logout);
+
 static struct device_attribute *sbp2_sysfs_sdev_attrs[] = {
        &dev_attr_ieee1394_id,
+       &dev_attr_logout,
        NULL
 };
                                                                                                                                               





