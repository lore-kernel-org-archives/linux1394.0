Date: Fri, 24 Oct 2008 15:26:20 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: [PATCH] firewire: fw-sbp2: fix races
Message-ID: <20081024192620.GA21181@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

 fw-sbp2.c |   41 +++++++++++++++++++++++++++++++----------
 1 file changed, 31 insertions(+), 10 deletions(-)

---

This patch fixes three races:
1: There's a small race between queue_delayed_work() and it's
   corresponding kref_get().  Do the kref_get first, and _put it again
   if the queue_delayed_work() failed, so there's no chance of the
   kref going to zero while the work is scheduled.
2: A SBP2_LOGOUT_REQUEST could be sent out with a login_id full of
   garbage.  Initialize it to an invalid value so we can tell if we
   ever got a valid login_id.
3: The nodeid and generation may have changed but the new values may not
   yet have been recorded in lu and tgt.  Use the latest values from
   the device in sbp2_release_target().

Signed-off-by: Jay Fenlason <fenlason@redhat.com>

--- linux-for-next/drivers/firewire/fw-sbp2.c	2008-10-07 13:43:45.000000000 -0400
+++ linux-sbp2-bad-nodeid/drivers/firewire/fw-sbp2.c	2008-10-24 15:04:37.000000000 -0400
@@ -301,6 +301,12 @@ struct sbp2_command_orb {
 };
 
 /*
+ * Use an invalid initial value, so we can detect attempts to logout before
+ * any login has succeeded.
+ */
+#define INVALID_LOGIN_ID 0x10000
+
+/*
  * List of devices with known bugs.
  *
  * The firmware_revision field, masked with 0xffff00, is the best
@@ -781,9 +787,22 @@ static void sbp2_release_target(struct k
 			scsi_remove_device(sdev);
 			scsi_device_put(sdev);
 		}
-		sbp2_send_management_orb(lu, tgt->node_id, lu->generation,
-				SBP2_LOGOUT_REQUEST, lu->login_id, NULL);
-
+		if (lu->login_id != INVALID_LOGIN_ID) {
+			int generation;
+			int node_id;
+			/*
+			 * tgt->node_id may be obsolete here if we failed
+			 * during initial login or after a bus reset where
+			 * the topology changed.
+			 */
+			generation    = device->generation;
+			smp_rmb();    /* node_id must not be older than genera!
+			node_id       = device->node_id;
+			sbp2_send_management_orb(lu, node_id,
+						 generation,
+						 SBP2_LOGOUT_REQUEST,
+						 lu->login_id, NULL);
+		}
 		fw_core_remove_address_handler(&lu->address_handler);
 		list_del(&lu->link);
 		kfree(lu);
@@ -798,19 +817,20 @@ static void sbp2_release_target(struct k
 
 static struct workqueue_struct *sbp2_wq;
 
+static void sbp2_target_put(struct sbp2_target *tgt)
+{
+	kref_put(&tgt->kref, sbp2_release_target);
+}
+
 /*
  * Always get the target's kref when scheduling work on one its units.
  * Each workqueue job is responsible to call sbp2_target_put() upon return.
  */
 static void sbp2_queue_work(struct sbp2_logical_unit *lu, unsigned long delay)
 {
-	if (queue_delayed_work(sbp2_wq, &lu->work, delay))
-		kref_get(&lu->tgt->kref);
-}
-
-static void sbp2_target_put(struct sbp2_target *tgt)
-{
-	kref_put(&tgt->kref, sbp2_release_target);
+	kref_get(&lu->tgt->kref);
+	if (!queue_delayed_work(sbp2_wq, &lu->work, delay))
+		sbp2_target_put(lu->tgt);
 }
 
 /*
@@ -971,6 +991,7 @@ static int sbp2_add_logical_unit(struct 
 
 	lu->tgt      = tgt;
 	lu->lun      = lun_entry & 0xffff;
+	lu->login_id = INVALID_LOGIN_ID;
 	lu->retries  = 0;
 	lu->has_sdev = false;
 	lu->blocked  = false;



