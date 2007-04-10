From: =?utf-8?q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>
Subject: [PATCH 4/5] Do an agent reset on error recovery.
Date: Tue, 10 Apr 2007 18:11:19 -0400
Message-Id: <11762430863077-git-send-email-krh@redhat.com>
In-Reply-To: <11762430863671-git-send-email-krh@redhat.com>
References: <1176243080579-git-send-email-krh@redhat.com>
	<11762430853030-git-send-email-krh@redhat.com>
	<11762430863671-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Also, implement the .eh_host_reset_handler callback instead of
.eh_abort_handler since that's what we're actually doing.

Signed-off-by: Kristian HÃ¸gsberg <krh@redhat.com>
---
 drivers/firewire/fw-sbp2.c |    9 +++++----
 1 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/firewire/fw-sbp2.c b/drivers/firewire/fw-sbp2.c
index a752523..c768834 100644
--- a/drivers/firewire/fw-sbp2.c
+++ b/drivers/firewire/fw-sbp2.c
@@ -1068,12 +1068,13 @@ static int sbp2_scsi_slave_configure(struct scsi_device *sdev)
  * Called by scsi stack when something has really gone wrong.  Usually
  * called when a command has timed-out for some reason.
  */
-static int sbp2_scsi_abort(struct scsi_cmnd *cmd)
+static int sbp2_scsi_host_reset_handler(struct scsi_cmnd *cmd)
 {
-	struct fw_unit *unit = (struct fw_unit *)cmd->device->host->hostdata[0];
+	struct fw_unit *unit =
+		(struct fw_unit *) cmd->device->host->hostdata[0];
 
 	fw_notify("sbp2_scsi_abort\n");
-
+	sbp2_agent_reset(unit);
 	sbp2_cancel_orbs(unit);
 
 	return SUCCESS;
@@ -1086,7 +1087,7 @@ static struct scsi_host_template scsi_driver_template = {
 	.queuecommand		= sbp2_scsi_queuecommand,
 	.slave_alloc		= sbp2_scsi_slave_alloc,
 	.slave_configure	= sbp2_scsi_slave_configure,
-	.eh_abort_handler	= sbp2_scsi_abort,
+	.eh_host_reset_handler	= sbp2_scsi_host_reset_handler,
 	.this_id		= -1,
 	.sg_tablesize		= SG_ALL,
 	.use_clustering		= ENABLE_CLUSTERING,
-- 
1.5.0.5




