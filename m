Subject: Re: FireWire stops when connecting third harddrive
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <001901c29791$d6144560$5201a8c0@PCTHOMAS>
References: <002701c296ba$053d44a0$5201a8c0@PCTHOMAS>
	 <1038550551.1865.14.camel@kino.dennedy.org>
	 <001901c29791$d6144560$5201a8c0@PCTHOMAS>
Content-Type: multipart/mixed; boundary="=-MhqLe02OOSoj2K7WxJk3"
Message-Id: <1038577648.1865.18.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 29 05:57:02 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Thomas Schwarze <LKA364@t-online.de>
Cc: linux1394-user <linux1394-user@lists.sourceforge.net>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

--=-MhqLe02OOSoj2K7WxJk3
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, 2002-11-29 at 05:26, Thomas Schwarze wrote:
> > Can you do us a favor and test the Oracle patch, and let us know if it
> > fixed the problem? If this is beyond your skill level I will try to
> find
> > the time to reproduce the problem and test the patches myself.
> 
> 
> Can you tell me the url, where I can find the patch?
> 

I have attached the patch. I will be testing it too to see if it's okay
to merge into our repository. It's always nice to have multiple reports.



--=-MhqLe02OOSoj2K7WxJk3
Content-Disposition: attachment; filename=sbp2-549.patch
Content-Type: text/x-patch; name=sbp2-549.patch; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Index: ./nodemgr.c
===================================================================
--- ./nodemgr.c
+++ ./.svn/tmp/nodemgr.c.63384.00001.tmp	2002-08-09 18:18:47.000000000 -0700
@@ -1002,9 +1002,10 @@
 					 addr, &buffer[0]) < 0) {
 			HPSB_ERR("ConfigROM quadlet transaction error for node "
 				 NODE_BUS_FMT, NODE_BUS_ARGS(nodeid));
-			return -1;
-		}
-		if (buffer[0])
+
+			if (i == 3)
+				return -1;
+		} else if (buffer[0])
 			break;
 
 		set_current_state(TASK_INTERRUPTIBLE);
Index: ./sbp2.c
===================================================================
--- ./sbp2.c
+++ ./.svn/tmp/sbp2.c.63384.00001.tmp	2002-08-09 18:18:47.000000000 -0700
@@ -530,6 +530,7 @@
 static struct hpsb_highlevel_ops sbp2_hl_ops = {
 	.add_host =	sbp2_add_host,
 	.remove_host =	sbp2_remove_host,
+	.host_reset =   sbp2_host_reset,
 };
 
 static struct hpsb_address_ops sbp2_ops = {
@@ -1125,6 +1126,8 @@
 		 * Ok, reconnect has failed. Perhaps we didn't
 		 * reconnect fast enough. Try doing a regular login.
 		 */
+		sbp2_logout_device(hi, scsi_id);
+
 		if (sbp2_login_device(hi, scsi_id)) {
 
 			/* Login failed too, just remove the device. */
@@ -1263,6 +1266,17 @@
 	sbp2_spin_unlock(&sbp2_host_info_lock, flags);
 }
 
+static void sbp2_host_reset(struct hpsb_host *host)
+{
+	struct list_head *lh;
+	struct sbp2scsi_host_info *hi;
+
+	list_for_each (lh, &sbp2_host_info_list) {
+		hi = list_entry(lh, struct sbp2scsi_host_info, list);
+		scsi_block_requests(hi->scsi_host);
+	}
+}
+
 /*
  * This function is where we first pull the node unique ids, and then
  * allocate memory and register a SBP-2 device.
@@ -2943,6 +2957,8 @@
 		}
 	}
 
+	scsi_unblock_requests(hi->scsi_host);
+
 	return;
 }
 
Index: ./sbp2.h
===================================================================
--- ./sbp2.h
+++ ./.svn/tmp/sbp2.h.63384.00001.tmp	2002-08-09 18:18:47.000000000 -0700
@@ -498,6 +498,7 @@
 static void sbp2_add_host(struct hpsb_host *host);
 static struct sbp2scsi_host_info *sbp2_find_host_info(struct hpsb_host *host);
 static void sbp2_remove_host(struct hpsb_host *host);
+static void sbp2_host_reset(struct hpsb_host *host);
 int sbp2_init(void);
 void sbp2_cleanup(void);
 static int sbp2_probe(struct unit_directory *ud);

--=-MhqLe02OOSoj2K7WxJk3
Content-Disposition: attachment; filename=sbp2-549.patch.README
Content-Type: text/x-readme; name=sbp2-549.patch.README; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

This fixes issues with bus resets during disk activity during heavy I/O

--
Manish Singh <manish.singh@oracle.com>

--=-MhqLe02OOSoj2K7WxJk3--




