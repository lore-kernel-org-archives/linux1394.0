Message-ID: <409BE7A9.1010804@gentoo.org>
From: Daniel Drake <dsd@gentoo.org>
MIME-Version: 1.0
Subject: SYSFS support for raw1394
Content-Type: multipart/mixed;
 boundary="------------010709070709080407030307"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  7 12:40:09 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------010709070709080407030307
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

I have had a look at modifying the raw1394 driver to export some info into 
sysfs, so that the /dev/raw1394 node can be created by udev.

The attached patch achieves this, but I think that instead of creating its own 
raw1394 class_simple it should hook up to the already existing ieee1394 
classes. Is this correct?

I also looked into hooking the raw1394 driver up to the central ieee1394 
classes, but those classes seem too centralised around scanning the bus and 
adding devices when found. I guess I would need to modify the nodemgr code to 
allow for more generalised class-orientated functions.

Any thoughts?

Daniel

--------------010709070709080407030307
Content-Type: text/plain;
 name="raw1394-sysfs.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="raw1394-sysfs.patch"

--- linux/drivers/ieee1394/raw1394.c.orig	2004-05-05 14:00:51.000000000 +0100
+++ linux/drivers/ieee1394/raw1394.c	2004-05-07 18:13:47.708316752 +0100
@@ -74,6 +74,8 @@ printk(KERN_INFO "raw1394:" fmt "\n" , #
 #define DBGMSG(fmt, args...)
 #endif
 
+static struct class_simple *raw1394_class;
+
 static LIST_HEAD(host_info_list);
 static int host_count;
 static spinlock_t host_info_lock = SPIN_LOCK_UNLOCKED;
@@ -2736,44 +2738,65 @@ static struct file_operations raw1394_fo
 
 static int __init init_raw1394(void)
 {
-	int ret;
+	int ret = 0;
 
 	hpsb_register_highlevel(&raw1394_highlevel);
 
-        devfs_mk_cdev(MKDEV(IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_RAW1394 * 16),
-			S_IFCHR | S_IRUSR | S_IWUSR, RAW1394_DEVICE_NAME);
+	raw1394_class = class_simple_create(THIS_MODULE, "raw1394");
+	if(IS_ERR(raw1394_class)) {
+		ret = PTR_ERR(raw1394_class);
+		goto out_unreg;
+	}
+
+	class_simple_device_add(raw1394_class,
+							MKDEV(IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_RAW1394 * 16),
+							NULL, RAW1394_DEVICE_NAME);
+	ret = devfs_mk_cdev(MKDEV(IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_RAW1394 * 16),
+						S_IFCHR | S_IRUSR | S_IWUSR, RAW1394_DEVICE_NAME);
+	if(ret)
+		goto out_class;
 
 	cdev_init(&raw1394_cdev, &raw1394_fops);
 	raw1394_cdev.owner = THIS_MODULE;
 	kobject_set_name(&raw1394_cdev.kobj, RAW1394_DEVICE_NAME);
 	ret = cdev_add(&raw1394_cdev, IEEE1394_RAW1394_DEV, 1);
 	if (ret) {
-                HPSB_ERR("raw1394 failed to register minor device block");
-                devfs_remove(RAW1394_DEVICE_NAME);
-                hpsb_unregister_highlevel(&raw1394_highlevel);
-                return ret;
-        }
+		HPSB_ERR("raw1394 failed to register minor device block");
+		goto out_dev;
+	}
 
-        HPSB_INFO("raw1394: /dev/%s device initialized", RAW1394_DEVICE_NAME);
+	HPSB_INFO("raw1394: /dev/%s device initialized", RAW1394_DEVICE_NAME);
 
 	ret = hpsb_register_protocol(&raw1394_driver);
 	if (ret) {
 		HPSB_ERR("raw1394: failed to register protocol");
 		cdev_del(&raw1394_cdev);
-		devfs_remove(RAW1394_DEVICE_NAME);
-		hpsb_unregister_highlevel(&raw1394_highlevel);
-		return ret;
+		goto out_dev;
 	}
 
-        return 0;
+	goto out;
+
+ out_dev:
+	devfs_remove(RAW1394_DEVICE_NAME);
+ out_class:
+	class_simple_device_remove(
+		MKDEV(IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_RAW1394 * 16));
+	class_simple_destroy(raw1394_class);
+ out_unreg:
+	hpsb_unregister_highlevel(&raw1394_highlevel);
+ out:
+	return ret;
 }
 
 static void __exit cleanup_raw1394(void)
 {
+	class_simple_device_remove(
+		MKDEV(IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_RAW1394 * 16));
+	class_simple_destroy(raw1394_class);
 	hpsb_unregister_protocol(&raw1394_driver);
 	cdev_del(&raw1394_cdev);
-        devfs_remove(RAW1394_DEVICE_NAME);
-        hpsb_unregister_highlevel(&raw1394_highlevel);
+	devfs_remove(RAW1394_DEVICE_NAME);
+	hpsb_unregister_highlevel(&raw1394_highlevel);
 }
 
 module_init(init_raw1394);

--------------010709070709080407030307--



