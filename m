Subject: Re: hotplug for raw1394, video1394, and dv1394
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030305160719.GE373@phunnypharm.org>
References: <1046874054.2350.793.camel@dvd.dennedy.org>
	 <20030305160719.GE373@phunnypharm.org>
Message-Id: <1046887380.25822.5.camel@dvd.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  5 10:06:09 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-03-05 at 11:07, Ben Collins wrote:
> On Wed, Mar 05, 2003 at 09:20:54AM -0500, Dan Dennedy wrote:
> > My client had me add hotplug support to the raw1394 and dv1394 drivers
> [....] 
> > Is it okay to submit this to subversion?
> > 
> Can we see the patch?

Index: ieee1394_hotplug.h
===================================================================
--- ieee1394_hotplug.h	(revision 813)
+++ ieee1394_hotplug.h	(working copy)
@@ -9,6 +9,14 @@
 #define IEEE1394_MATCH_SPECIFIER_ID	0x0004
 #define IEEE1394_MATCH_VERSION		0x0008
 
+/*
+ * Unit spec id and sw version entry for some protocols
+ */
+#define AVC_UNIT_SPEC_ID_ENTRY					0x0000A02D
+#define AVC_SW_VERSION_ENTRY					0x00010001
+#define CAMERA_UNIT_SPEC_ID_ENTRY				0x0000A02D
+#define CAMERA_SW_VERSION_ENTRY					0x00000100
+
 struct ieee1394_device_id {
 	u32 match_flags;
 	u32 vendor_id;
Index: raw1394.c
===================================================================
--- raw1394.c	(revision 813)
+++ raw1394.c	(working copy)
@@ -48,6 +48,7 @@
 #include "highlevel.h"
 #include "iso.h"
 #include "ieee1394_transactions.h"
+#include "ieee1394_hotplug.h"
 #include "raw1394.h"
 #include "raw1394-private.h"
 
@@ -2484,6 +2485,69 @@
         return 0;
 }
 
+/*** HOTPLUG STUFF
**********************************************************/
+/*
+ * Export information about protocols/devices supported by this driver.
+ */
+static struct ieee1394_device_id raw1394_AVC_id_table[] = {
+	{
+		.match_flags =IEEE1394_MATCH_SPECIFIER_ID |
+		              IEEE1394_MATCH_VERSION,
+		.specifier_id = AVC_UNIT_SPEC_ID_ENTRY & 0xffffff,
+		.version =    AVC_SW_VERSION_ENTRY & 0xffffff
+	},
+	{ }
+};
+static struct ieee1394_device_id raw1394_CAMERA_id_table[] = {
+	{
+		.match_flags =IEEE1394_MATCH_SPECIFIER_ID |
+		              IEEE1394_MATCH_VERSION,
+		.specifier_id = CAMERA_UNIT_SPEC_ID_ENTRY & 0xffffff,
+		.version =    CAMERA_SW_VERSION_ENTRY & 0xffffff
+	},
+	{ }
+};
+
+static int raw1394_probe(struct unit_directory *ud);
+static void raw1394_disconnect(struct unit_directory *ud);
+static void raw1394_update(struct unit_directory *ud);
+	
+static struct hpsb_protocol_driver raw1394_AVC_driver = {
+	.name =		"raw1394 AV/C Driver",
+	.id_table = 	raw1394_AVC_id_table,
+	.probe = 		raw1394_probe,
+	.disconnect = 	raw1394_disconnect,
+	.update = 	raw1394_update
+};
+
+static struct hpsb_protocol_driver raw1394_CAMERA_driver = {
+	.name =		"raw1394 Digital Camera Driver",
+	.id_table = 	raw1394_CAMERA_id_table,
+	.probe = 		raw1394_probe,
+	.disconnect = 	raw1394_disconnect,
+	.update = 	raw1394_update
+};
+
+MODULE_DEVICE_TABLE(ieee1394, raw1394_AVC_id_table);
+
+static int raw1394_probe(struct unit_directory *ud)
+{
+	/* we should do an AV/C transaction to get a valid subunit, but since
+	   Tape Recorder Player subunit is nearly the only thing on the
market....
+	*/
+	return 0;
+}
+
+static void raw1394_disconnect(struct unit_directory *ud)
+{
+}
+
+static void raw1394_update(struct unit_directory *ud)
+{
+}
+
+/******************************************************************************/
+
 static struct hpsb_highlevel_ops hl_ops = {
         .add_host =    add_host,
         .remove_host = remove_host,
@@ -2526,6 +2590,8 @@
                 return -EBUSY;
         }
         printk(KERN_INFO "raw1394: /dev/%s device initialized\n",
RAW1394_DEVICE_NAME);
+		hpsb_register_protocol(&raw1394_AVC_driver);
+		hpsb_register_protocol(&raw1394_CAMERA_driver);
         return 0;
 }
 
Index: video1394.c
===================================================================
--- video1394.c	(revision 813)
+++ video1394.c	(working copy)
@@ -52,6 +52,7 @@
 #include "highlevel.h"
 #include "video1394.h"
 #include "dma.h"
+#include "ieee1394_hotplug.h"
 
 #include "ohci1394.h"
 
@@ -1241,6 +1242,50 @@
 	return 0;
 }
 
+/*** HOTPLUG STUFF
**********************************************************/
+/*
+ * Export information about protocols/devices supported by this driver.
+ */
+static struct ieee1394_device_id video1394_id_table[] = {
+	{
+		.match_flags =IEEE1394_MATCH_SPECIFIER_ID |
+		              IEEE1394_MATCH_VERSION,
+		.specifier_id = CAMERA_UNIT_SPEC_ID_ENTRY & 0xffffff,
+		.version =    CAMERA_SW_VERSION_ENTRY & 0xffffff
+	},
+	{ }
+};
+
+static int video1394_probe(struct unit_directory *ud);
+static void video1394_disconnect(struct unit_directory *ud);
+static void video1394_update(struct unit_directory *ud);
+	
+static struct hpsb_protocol_driver video1394_driver = {
+	.name =		"1394 Digital Camera Driver",
+	.id_table = 	video1394_id_table,
+	.probe = 		video1394_probe,
+	.disconnect = 	video1394_disconnect,
+	.update = 	video1394_update
+};
+
+MODULE_DEVICE_TABLE(ieee1394, video1394_id_table);
+
+static int video1394_probe(struct unit_directory *ud)
+{
+	return 0;
+}
+
+static void video1394_disconnect(struct unit_directory *ud)
+{
+	/* hmmm... unlisten? */
+}
+
+static void video1394_update(struct unit_directory *ud)
+{
+}
+
+/******************************************************************************/
+
 static struct file_operations video1394_fops=
 {
 	.owner =	THIS_MODULE,
@@ -1281,6 +1326,7 @@
 				      S_IFCHR | S_IRUSR | S_IWUSR,
 				      &video1394_fops, NULL);
 
+	hpsb_register_protocol(&video1394_driver);
 	return 0;
 }
 
Index: dv1394.c
===================================================================
--- dv1394.c	(revision 813)
+++ dv1394.c	(working copy)
@@ -117,6 +117,7 @@
 #include "hosts.h"
 #include "ieee1394_core.h"
 #include "highlevel.h"	
+#include "ieee1394_hotplug.h"
 #include "dv1394.h"
 #include "dv1394-private.h"
 
@@ -138,7 +139,7 @@
        (will cause undeflows if your machine is too slow!)
 */
 
-#define DV1394_DEBUG_LEVEL 0
+#define DV1394_DEBUG_LEVEL 1
 
 /* for debugging use ONLY: allow more than one open() of the device */
 /* #define DV1394_ALLOW_MORE_THAN_ONE_OPEN 1 */
@@ -2564,6 +2565,53 @@
 }
 #endif /* CONFIG_DEVFS_FS */
 
+
+/*** HOTPLUG STUFF
**********************************************************/
+/*
+ * Export information about protocols/devices supported by this driver.
+ */
+static struct ieee1394_device_id dv1394_id_table[] = {
+	{
+		.match_flags =IEEE1394_MATCH_SPECIFIER_ID |
+		              IEEE1394_MATCH_VERSION,
+		.specifier_id = AVC_UNIT_SPEC_ID_ENTRY & 0xffffff,
+		.version =    AVC_SW_VERSION_ENTRY & 0xffffff
+	},
+	{ }
+};
+
+static int dv1394_probe(struct unit_directory *ud);
+static void dv1394_disconnect(struct unit_directory *ud);
+static void dv1394_update(struct unit_directory *ud);
+	
+static struct hpsb_protocol_driver dv1394_driver = {
+	.name =		"DV/1394 Driver",
+	.id_table = 	dv1394_id_table,
+	.probe = 		dv1394_probe,
+	.disconnect = 	dv1394_disconnect,
+	.update = 	dv1394_update
+};
+
+MODULE_DEVICE_TABLE(ieee1394, dv1394_id_table);
+
+static int dv1394_probe(struct unit_directory *ud)
+{
+	/* we should do an AV/C transaction to get a valid subunit, but since
+	   Tape Recorder Player subunit is nearly the only thing on the
market....
+	*/
+	return 0;
+}
+
+static void dv1394_disconnect(struct unit_directory *ud)
+{
+	/* hmmm... shutdown? */
+}
+
+static void dv1394_update(struct unit_directory *ud)
+{
+	/* research integration with dv1394_host_reset */
+}
+
 /*** IEEE1394 HPSB CALLBACKS
***********************************************/
 
 static int dv1394_init(struct ti_ohci *ohci, enum pal_or_ntsc format,
enum modes mode)
@@ -2642,6 +2690,8 @@
 			goto err_free;
 #endif
 
+	hpsb_register_protocol(&dv1394_driver);
+
 	debug_printk("dv1394: dv1394_init() OK on ID %d\n", video->id);
 	
 	return 0;
Index: video1394.h
===================================================================
--- video1394.h	(revision 813)
+++ video1394.h	(working copy)
@@ -75,5 +75,4 @@
 	struct timeval filltime;	/* time of buffer full */
 };
 
-
 #endif






