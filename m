From: Manish Singh <manish.singh@oracle.com>
Subject: SBP2 host reset patch
Message-ID: <20030204012821.GA9396@ca-server1.us.oracle.com>
Reply-To: Manish Singh <manish.singh@oracle.com>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="RnlQjJ0d97Da+TV1"
Content-Disposition: inline
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  3 17:29:12 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: jamesg@filanet.com
Cc: linux1394-devel@lists.sourceforge.net

--RnlQjJ0d97Da+TV1
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following patch fixes I/O errors due to sbp2 devices being unavailable
due to a host reset. It simply blocks the requests for the duration of
the host reset. I've also added a call to logout from the device before
trying to login again, in case reconnect fails, since otherwise the
login was failing sometimes.

-Manish

--RnlQjJ0d97Da+TV1
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="sbp2-host-reset.patch"

Index: sbp2.c
===================================================================
--- sbp2.c	(revision 765)
+++ sbp2.c	(working copy)
@@ -541,6 +541,7 @@
 static struct hpsb_highlevel_ops sbp2_hl_ops = {
 	.add_host =	sbp2_add_host,
 	.remove_host =	sbp2_remove_host,
+	.host_reset =   sbp2_host_reset,
 };
 
 static struct hpsb_address_ops sbp2_ops = {
@@ -1136,6 +1137,8 @@
 		 * Ok, reconnect has failed. Perhaps we didn't
 		 * reconnect fast enough. Try doing a regular login.
 		 */
+		sbp2_logout_device(hi, scsi_id);
+
 		if (sbp2_login_device(hi, scsi_id)) {
 
 			/* Login failed too, just remove the device. */
@@ -1274,6 +1277,17 @@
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
@@ -2946,6 +2960,8 @@
 		}
 	}
 
+	scsi_unblock_requests(hi->scsi_host);
+
 	return;
 }
 
Index: sbp2.h
===================================================================
--- sbp2.h	(revision 765)
+++ sbp2.h	(working copy)
@@ -493,6 +493,7 @@
 static void sbp2_add_host(struct hpsb_host *host);
 static struct sbp2scsi_host_info *sbp2_find_host_info(struct hpsb_host *host);
 static void sbp2_remove_host(struct hpsb_host *host);
+static void sbp2_host_reset(struct hpsb_host *host);
 int sbp2_init(void);
 void sbp2_cleanup(void);
 static int sbp2_probe(struct unit_directory *ud);

--RnlQjJ0d97Da+TV1--



