Message-ID: <44DDB35C.1000700@s5r6.in-berlin.de>
Date: Sat, 12 Aug 2006 12:54:20 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFT PATCH 2.6.17.x] ieee1394: sbp2: handle
	"sbp2util_node_write_no_wait failed"
References: <tkrat.acb16bacf038a751@s5r6.in-berlin.de>
In-Reply-To: <tkrat.acb16bacf038a751@s5r6.in-berlin.de>
Content-Type: multipart/mixed; boundary="------------030700000409060901060100"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Oleg Verych <olecom@gmail.com>, Toerless Eckert <eckert@i4.informatik.uni-erlangen.de>, piergiorgio.sartor@nexgo.de

This is a multi-part message in MIME format.
--------------030700000409060901060100
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

(I am replying to myself because my other mail service provider is in
trouble.)

I wrote:
> This patch aims to fix http://bugzilla.kernel.org/show_bug.cgi?id=6948 .

See the attachment.

 drivers/ieee1394/sbp2.c |   85 +++++++++++++++++++++++++++++++++-------
 drivers/ieee1394/sbp2.h |    3 +
 2 files changed, 74 insertions(+), 14 deletions(-)
-- 
Stefan Richter
-=====-=-==- =--- -=-==
http://arcgraph.de/sr/

--------------030700000409060901060100
Content-Type: text/plain;	name*0="140-2.6.17.8-ieee1394-sbp2-handle-sbp2util_node_write_no_wait-fa";
 name*1="iled.patch.txt"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
	filename*0="140-2.6.17.8-ieee1394-sbp2-handle-sbp2util_node_write_no_wai";
	filename*1="t-failed.patch.txt"

ieee1394: sbp2: handle "sbp2util_node_write_no_wait failed"

This patch aims to fix http://bugzilla.kernel.org/show_bug.cgi?id=6948 .

Because sbp2 writes to the target's fetch agent's registers from within
atomic context, it cannot sleep to guaranteedly get a free transaction
label.  This may repeatedly lead to "sbp2util_node_write_no_wait failed"
and consequently to SCSI command abortion after timeout.  A likely cause
is that many queue_command tasklets may occur before khpsbpkt (the
ieee1394 driver's thread which cleans up after finished transactions) is
woken up to recycle tlabels.

Sbp2 now schedules a workqueue job whenever sbp2_link_orb_command fails
in sbp2util_node_write_no_wait.  The job will reliably get a transaction
label because it can sleep.  We use the kernel-wide shared workqueue
because it is unlikely that the job itself actually needs to sleep (and
if it does, it won't sleep long).

As a first test version, this patch contains some debug code and was
created for application to 2.6.17.x.  Please test.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: piergiorgio.sartor@nexgo.de
Cc: Oleg Verych <olecom@gmail.com>
Cc: Toerless Eckert <eckert@i4.informatik.uni-erlangen.de>

Index: linux-2.6.17.8/drivers/ieee1394/sbp2.h
===================================================================
--- linux-2.6.17.8.orig/drivers/ieee1394/sbp2.h	2006-08-12 11:50:52.000000000 +0200
+++ linux-2.6.17.8/drivers/ieee1394/sbp2.h	2006-08-12 12:01:05.000000000 +0200
@@ -344,6 +344,9 @@ struct scsi_id_instance_data {
 
 	/* Device specific workarounds/brokeness */
 	unsigned workarounds;
+
+	atomic_t unfinished_reset;
+	struct work_struct protocol_work;
 };
 
 /* Sbp2 host data structure (one per IEEE1394 host) */
Index: linux-2.6.17.8/drivers/ieee1394/sbp2.c
===================================================================
--- linux-2.6.17.8.orig/drivers/ieee1394/sbp2.c	2006-08-12 11:50:52.000000000 +0200
+++ linux-2.6.17.8/drivers/ieee1394/sbp2.c	2006-08-12 12:09:42.000000000 +0200
@@ -466,6 +466,36 @@ static int sbp2util_node_write_no_wait(s
 	return 0;
 }
 
+static void sbp2util_notify_fetch_agent(struct scsi_id_instance_data *scsi_id,
+					u64 offset, quadlet_t *data, size_t len)
+{
+	if (offset == SBP2_ORB_POINTER_OFFSET) {
+		data[0] = ORB_SET_NODE_ID(scsi_id->hi->host->node_id);
+		data[1] = scsi_id->last_orb_dma;
+		sbp2util_cpu_to_be32_buffer(data, 8);
+	}
+	if (hpsb_node_write(scsi_id->ne,
+			    scsi_id->sbp2_command_block_agent_addr + offset,
+			    data, len))
+		SBP2_ERR("sbp2util_notify_fetch_agent failed.");
+	if(!atomic_read(&scsi_id->unfinished_reset))
+		scsi_unblock_requests(scsi_id->scsi_host);
+}
+
+static void sbp2util_write_orb_pointer(void *p)
+{
+	quadlet_t data[2];
+	// SBP2_INFO("sbp2util_write_orb_pointer");
+	sbp2util_notify_fetch_agent(p, SBP2_ORB_POINTER_OFFSET, data, 8);
+}
+
+static void sbp2util_write_doorbell(void *p)
+{
+	quadlet_t data = 0;
+	// SBP2_INFO("sbp2util_write_doorbell");
+	sbp2util_notify_fetch_agent(p, SBP2_DOORBELL_OFFSET, &data, 4);
+}
+
 /*
  * This function is called to create a pool of command orbs used for
  * command processing. It is called when a new sbp2 device is detected.
@@ -706,6 +736,7 @@ static int sbp2_remove(struct device *de
 	if (!scsi_id)
 		return 0;
 
+	atomic_set(&scsi_id->unfinished_reset, 0);
 	if (scsi_id->scsi_host) {
 		/* Get rid of enqueued commands if there is no chance to
 		 * send them. */
@@ -733,6 +764,7 @@ static int sbp2_update(struct unit_direc
 
 	SBP2_DEBUG_ENTER();
 
+	atomic_set(&scsi_id->unfinished_reset, 0);
 	if (sbp2_reconnect_device(scsi_id)) {
 
 		/*
@@ -797,6 +829,8 @@ static struct scsi_id_instance_data *sbp
 	INIT_LIST_HEAD(&scsi_id->scsi_list);
 	spin_lock_init(&scsi_id->sbp2_command_orb_lock);
 	scsi_id->sbp2_lun = 0;
+	atomic_set(&scsi_id->unfinished_reset, 0);
+	INIT_WORK(&scsi_id->protocol_work, NULL, NULL);
 
 	ud->device.driver_data = scsi_id;
 
@@ -881,8 +915,10 @@ static void sbp2_host_reset(struct hpsb_
 	hi = hpsb_get_hostinfo(&sbp2_highlevel, host);
 
 	if (hi) {
-		list_for_each_entry(scsi_id, &hi->scsi_ids, scsi_list)
+		list_for_each_entry(scsi_id, &hi->scsi_ids, scsi_list) {
+			atomic_set(&scsi_id->unfinished_reset, 1);
 			scsi_block_requests(scsi_id->scsi_host);
+		}
 	}
 }
 
@@ -1035,6 +1071,9 @@ static void sbp2_remove_device(struct sc
 		scsi_host_put(scsi_id->scsi_host);
 	}
 
+	cancel_delayed_work(&scsi_id->protocol_work);
+	flush_scheduled_work();
+
 	sbp2util_remove_command_orb_pool(scsi_id);
 
 	list_del(&scsi_id->scsi_list);
@@ -1702,10 +1741,12 @@ static int sbp2_agent_reset(struct scsi_
 
 	data = ntohl(SBP2_AGENT_RESET_DATA);
 	addr = scsi_id->sbp2_command_block_agent_addr + SBP2_AGENT_RESET_OFFSET;
+	cancel_delayed_work(&scsi_id->protocol_work);
 
-	if (wait)
+	if (wait) {
+		flush_scheduled_work();
 		retval = hpsb_node_write(scsi_id->ne, addr, &data, 4);
-	else
+	} else
 		retval = sbp2util_node_write_no_wait(scsi_id->ne, addr, &data, 4);
 
 	if (retval < 0) {
@@ -1960,6 +2001,7 @@ static int sbp2_link_orb_command(struct 
 	struct sbp2_command_orb *command_orb = &command->command_orb;
 	struct node_entry *ne = scsi_id->ne;
 	u64 addr;
+	// static int workqueue_debug; /* enforce use of the workqueue */
 
 	outstanding_orb_incr;
 	SBP2_ORB_DEBUG("sending command orb %p, total orbs = %x",
@@ -1987,16 +2029,28 @@ static int sbp2_link_orb_command(struct 
 
 		SBP2_ORB_DEBUG("write command agent, command orb %p", command_orb);
 
-		if (sbp2util_node_write_no_wait(ne, addr, data, 8) < 0) {
-			SBP2_ERR("sbp2util_node_write_no_wait failed.\n");
-			return -EIO;
+		scsi_id->last_orb = command_orb;
+		scsi_id->last_orb_dma = command->command_orb_dma;
+
+		if (// ++workqueue_debug > 7 ||
+		    sbp2util_node_write_no_wait(ne, addr, data, 8) < 0) {
+			// workqueue_debug = 0;
+			/*
+			 * We certainly ran out of transaction labels, perhaps
+			 * just because there were no context switches which
+			 * gave khpsbpkt a chance to collect free tlabels. Try
+			 * again in non-atomic context. If necessary, the work-
+			 * queue job will sleep to guaranteedly get a tlabel.
+			 */
+			scsi_block_requests(scsi_id->scsi_host);
+			PREPARE_WORK(&scsi_id->protocol_work,
+				     sbp2util_write_orb_pointer, scsi_id);
+			schedule_work(&scsi_id->protocol_work);
+			return 0;
 		}
 
 		SBP2_ORB_DEBUG("write command agent complete");
 
-		scsi_id->last_orb = command_orb;
-		scsi_id->last_orb_dma = command->command_orb_dma;
-
 	} else {
 		quadlet_t data;
 
@@ -2024,14 +2078,17 @@ static int sbp2_link_orb_command(struct 
 
 		SBP2_ORB_DEBUG("ring doorbell, command orb %p", command_orb);
 
-		if (sbp2util_node_write_no_wait(ne, addr, &data, 4) < 0) {
-			SBP2_ERR("sbp2util_node_write_no_wait failed");
-			return -EIO;
-		}
-
 		scsi_id->last_orb = command_orb;
 		scsi_id->last_orb_dma = command->command_orb_dma;
 
+		if (// ++workqueue_debug > 7 ||
+		    sbp2util_node_write_no_wait(ne, addr, &data, 4) < 0) {
+			// workqueue_debug = 0;
+			scsi_block_requests(scsi_id->scsi_host);
+			PREPARE_WORK(&scsi_id->protocol_work,
+				     sbp2util_write_doorbell, scsi_id);
+			schedule_work(&scsi_id->protocol_work);
+		}
 	}
 	return 0;
 }

--------------030700000409060901060100--



