Date: Thu, 27 Mar 2008 01:24:50 -0400 (EDT)
From: "Robert P. J. Day" <rpjday@crashcourse.ca>
Subject: superfluous naming of kobjects?
Message-ID: <alpine.LFD.1.00.0803270119090.28102@localhost.localdomain>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


  as a followup (and correction) to my earlier post, there are three
source files in the drivers/ieee1394/ directory that invoke the
routine kobject_set_name():

$ grep kobject_set_name *
dv1394.c:       kobject_set_name(&dv1394_cdev.kobj, "dv1394");
raw1394.c:      kobject_set_name(&raw1394_cdev.kobj, RAW1394_DEVICE_NAME);
video1394.c:    kobject_set_name(&video1394_cdev.kobj, VIDEO1394_DRIVER_NAME);
$

  however, as i understand it from a recent email exchange with greg
kh, there is no value to setting the name of a kobject unless you're
adding it to the sysfs hierarchy, say with kobject_add().

  if we pick, as an example, dv1394.c:

...
static int __init dv1394_init_module(void)
{
        int ret;

        printk(KERN_WARNING
               "NOTE: The dv1394 driver is unsupported and may be removed in a "
               "future Linux release. Use raw1394 instead.\n");

        cdev_init(&dv1394_cdev, &dv1394_fops);
        dv1394_cdev.owner = THIS_MODULE;
        kobject_set_name(&dv1394_cdev.kobj, "dv1394");
        ret = cdev_add(&dv1394_cdev, IEEE1394_DV1394_DEV, 16);
        if (ret) {
                printk(KERN_ERR "dv1394: unable to register character device\n");
                return ret;
        }
...

  so, since this kobject is not being added to the sysfs tree, there
appears to be no value in giving it a name via kobject_set_name().  is
there some reason for the naming above (and in the other two source
files)?

rday
--

========================================================================
Robert P. J. Day
Linux Consulting, Training and Annoying Kernel Pedantry:
    Have classroom, will lecture.

http://crashcourse.ca                          Waterloo, Ontario, CANADA
========================================================================



