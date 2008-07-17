Date: Thu, 17 Jul 2008 15:47:30 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: [patch v2] fw_send_request_sync()
Message-ID: <20080717194730.GA30531@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Now cleaned up to pass checkpatch.pl:
total: 0 errors, 0 warnings, 313 lines checked

patch.2.patch has no obvious style problems and is ready for submission.

Also, this adds a retry paramater to the control structure, and uses 0
in the current set of call to fw_send_request_sync(), making its
behavior identical to the old code.  We can now consider what the
proper retry behavior should be for each of calls.

This is diffed against the latest fedora kernel sources, and lightly
tested by me on i686.

 fw-card.c        |   54 ++++++++++++++++++-----------------------------------
 fw-device.c      |   50 ++++++++++++++++---------------------------------
 fw-sbp2.c        |   56 ++++++++++++++++++++++++++-----------------------------
 fw-transaction.c |   29 ++++++++++++++++++++++++++++
 fw-transaction.h |   37 ++++++++++++++++++++++++++++++++++++
 5 files changed, 129 insertions(+), 97 deletions(-)

Signed-off-by: Jay Fenlason <fenlason@redhat.com>

diff -rup kernel-2.6.26/linux-2.6.26.noarch/drivers/firewire/fw-card.c ../../firewire/srs-2/fw-card.c
--- kernel-2.6.26/linux-2.6.26.noarch/drivers/firewire/fw-card.c	2008-07-17 14:35:18.000000000 -0400
+++ ../../firewire/srs-2/fw-card.c	2008-07-17 15:19:56.000000000 -0400
@@ -189,39 +189,18 @@ static const char gap_count_table[] = {
 	63, 5, 7, 8, 10, 13, 16, 18, 21, 24, 26, 29, 32, 35, 37, 40
 };
 
-struct bm_data {
-	struct fw_transaction t;
-	struct {
-		__be32 arg;
-		__be32 data;
-	} lock;
-	u32 old;
-	int rcode;
-	struct completion done;
-};
-
-static void
-complete_bm_lock(struct fw_card *card, int rcode,
-		 void *payload, size_t length, void *data)
-{
-	struct bm_data *bmd = data;
-
-	if (rcode == RCODE_COMPLETE)
-		bmd->old = be32_to_cpu(*(__be32 *) payload);
-	bmd->rcode = rcode;
-	complete(&bmd->done);
-}
-
 static void
 fw_card_bm_work(struct work_struct *work)
 {
 	struct fw_card *card = container_of(work, struct fw_card, work.work);
 	struct fw_device *root_device;
 	struct fw_node *root_node, *local_node;
-	struct bm_data bmd;
 	unsigned long flags;
 	int root_id, new_root_id, irm_id, gap_count, generation, grace;
 	bool do_reset = false;
+	struct fw_sync_transaction bmd;
+	__be32 bmd_lock[2];
+	__be32 bmd_data;
 
 	spin_lock_irqsave(&card->lock, flags);
 	local_node = card->local_node;
@@ -263,19 +242,23 @@ fw_card_bm_work(struct work_struct *work
 			goto pick_me;
 		}
 
-		bmd.lock.arg = cpu_to_be32(0x3f);
-		bmd.lock.data = cpu_to_be32(local_node->node_id);
+		bmd_lock[0] = cpu_to_be32(0x3f);
+		bmd_lock[1] = cpu_to_be32(local_node->node_id);
+		bmd.card = card;
+		bmd.tcode = TCODE_LOCK_COMPARE_SWAP;
+		bmd.node_id = irm_id;
+		bmd.generation = generation;
+		bmd.speed = SCODE_100;
+		bmd.offset = CSR_REGISTER_BASE + CSR_BUS_MANAGER_ID;
+		bmd.retries = 0;
+		bmd.in_length = sizeof(bmd_lock);
+		bmd.in_data = &bmd_lock[0];
+		bmd.out_length = 4;
+		bmd.out_data = &bmd_data;
 
 		spin_unlock_irqrestore(&card->lock, flags);
 
-		init_completion(&bmd.done);
-		fw_send_request(card, &bmd.t, TCODE_LOCK_COMPARE_SWAP,
-				irm_id, generation,
-				SCODE_100, CSR_REGISTER_BASE + CSR_BUS_MANAGER_ID,
-				&bmd.lock, sizeof(bmd.lock),
-				complete_bm_lock, &bmd);
-		wait_for_completion(&bmd.done);
-
+		fw_send_request_sync(&bmd);
 		if (bmd.rcode == RCODE_GENERATION) {
 			/*
 			 * Another bus reset happened. Just return,
@@ -284,7 +267,8 @@ fw_card_bm_work(struct work_struct *work
 			goto out;
 		}
 
-		if (bmd.rcode == RCODE_COMPLETE && bmd.old != 0x3f)
+		if (bmd.rcode == RCODE_COMPLETE
+		    && bmd_data != cpu_to_be32(0x3f))
 			/* Somebody else is BM, let them do the work. */
 			goto out;
 
diff -rup kernel-2.6.26/linux-2.6.26.noarch/drivers/firewire/fw-device.c ../../firewire/srs-2/fw-device.c
--- kernel-2.6.26/linux-2.6.26.noarch/drivers/firewire/fw-device.c	2008-07-17 14:35:18.000000000 -0400
+++ ../../firewire/srs-2/fw-device.c	2008-07-17 15:19:56.000000000 -0400
@@ -381,46 +381,30 @@ static struct device_attribute fw_device
 	__ATTR_NULL,
 };
 
-struct read_quadlet_callback_data {
-	struct completion done;
-	int rcode;
-	u32 data;
-};
-
-static void
-complete_transaction(struct fw_card *card, int rcode,
-		     void *payload, size_t length, void *data)
-{
-	struct read_quadlet_callback_data *callback_data = data;
-
-	if (rcode == RCODE_COMPLETE)
-		callback_data->data = be32_to_cpu(*(__be32 *)payload);
-	callback_data->rcode = rcode;
-	complete(&callback_data->done);
-}
-
 static int
 read_rom(struct fw_device *device, int generation, int index, u32 *data)
 {
-	struct read_quadlet_callback_data callback_data;
-	struct fw_transaction t;
-	u64 offset;
+	struct fw_sync_transaction t;
+	__be32 tmp;
 
+	t.card = device->card;
+	t.tcode = TCODE_READ_QUADLET_REQUEST;
+	t.generation = generation;
 	/* device->node_id, accessed below, must not be older than generation */
 	smp_rmb();
+	t.node_id = device->node_id;
+	t.speed = device->max_speed;
+	t.offset = (CSR_REGISTER_BASE | CSR_CONFIG_ROM) + index * 4;
+	t.retries = 0;
+	t.in_length = 0;
+	t.in_data = NULL;
+	t.out_length = sizeof(__be32);
+	t.out_data = &tmp;
+	fw_send_request_sync(&t);
+	if (t.rcode == RCODE_COMPLETE)
+		*data = be32_to_cpu(tmp);
 
-	init_completion(&callback_data.done);
-
-	offset = (CSR_REGISTER_BASE | CSR_CONFIG_ROM) + index * 4;
-	fw_send_request(device->card, &t, TCODE_READ_QUADLET_REQUEST,
-			device->node_id, generation, device->max_speed,
-			offset, NULL, 4, complete_transaction, &callback_data);
-
-	wait_for_completion(&callback_data.done);
-
-	*data = callback_data.data;
-
-	return callback_data.rcode;
+	return t.rcode;
 }
 
 #define READ_BIB_ROM_SIZE	256
diff -rup kernel-2.6.26/linux-2.6.26.noarch/drivers/firewire/fw-sbp2.c ../../firewire/srs-2/fw-sbp2.c
--- kernel-2.6.26/linux-2.6.26.noarch/drivers/firewire/fw-sbp2.c	2008-07-17 14:35:18.000000000 -0400
+++ ../../firewire/srs-2/fw-sbp2.c	2008-07-17 15:19:56.000000000 -0400
@@ -621,25 +621,24 @@ sbp2_send_management_orb(struct sbp2_log
 	return retval;
 }
 
-static void
-complete_agent_reset_write(struct fw_card *card, int rcode,
-			   void *payload, size_t length, void *done)
-{
-	complete(done);
-}
-
 static void sbp2_agent_reset(struct sbp2_logical_unit *lu)
 {
 	struct fw_device *device = fw_device(lu->tgt->unit->device.parent);
-	DECLARE_COMPLETION_ONSTACK(done);
-	struct fw_transaction t;
-	static u32 z;
+	struct fw_sync_transaction t;
+	static __be32 z;
 
-	fw_send_request(device->card, &t, TCODE_WRITE_QUADLET_REQUEST,
-			lu->tgt->node_id, lu->generation, device->max_speed,
-			lu->command_block_agent_address + SBP2_AGENT_RESET,
-			&z, sizeof(z), complete_agent_reset_write, &done);
-	wait_for_completion(&done);
+	t.card = device->card;
+	t.tcode = TCODE_WRITE_QUADLET_REQUEST;
+	t.node_id = lu->tgt->node_id;
+	t.generation = lu->generation;
+	t.speed = device->max_speed;
+	t.offset = lu->command_block_agent_address + SBP2_AGENT_RESET;
+	t.retries = 0;
+	t.in_length = sizeof(z);
+	t.in_data = &z;
+	t.out_length = 0;
+	t.out_data = NULL;
+	fw_send_request_sync(&t);
 }
 
 static void
@@ -823,13 +822,6 @@ static void sbp2_target_put(struct sbp2_
 	kref_put(&tgt->kref, sbp2_release_target);
 }
 
-static void
-complete_set_busy_timeout(struct fw_card *card, int rcode,
-			  void *payload, size_t length, void *done)
-{
-	complete(done);
-}
-
 /*
  * Write retransmit retry values into the BUSY_TIMEOUT register.
  * - The single-phase retry protocol is supported by all SBP-2 devices, but the
@@ -849,17 +841,23 @@ complete_set_busy_timeout(struct fw_card
 static void sbp2_set_busy_timeout(struct sbp2_logical_unit *lu)
 {
 	struct fw_device *device = fw_device(lu->tgt->unit->device.parent);
-	DECLARE_COMPLETION_ONSTACK(done);
-	struct fw_transaction t;
+	struct fw_sync_transaction t;
 	static __be32 busy_timeout;
 
 	busy_timeout = cpu_to_be32(SBP2_CYCLE_LIMIT | SBP2_RETRY_LIMIT);
 
-	fw_send_request(device->card, &t, TCODE_WRITE_QUADLET_REQUEST,
-			lu->tgt->node_id, lu->generation, device->max_speed,
-			CSR_REGISTER_BASE + CSR_BUSY_TIMEOUT, &busy_timeout,
-			sizeof(busy_timeout), complete_set_busy_timeout, &done);
-	wait_for_completion(&done);
+	t.card = device->card;
+	t.tcode = TCODE_WRITE_QUADLET_REQUEST;
+	t.node_id = lu->tgt->node_id;
+	t.generation = lu->generation;
+	t.speed = device->max_speed;
+	t.offset = CSR_REGISTER_BASE + CSR_BUSY_TIMEOUT;
+	t.retries = 0;
+	t.in_length = sizeof(busy_timeout);
+	t.in_data = &busy_timeout;
+	t.out_length = 0;
+	t.out_data = NULL;
+	fw_send_request_sync(&t);
 }
 
 static void sbp2_reconnect(struct work_struct *work);
diff -rup kernel-2.6.26/linux-2.6.26.noarch/drivers/firewire/fw-transaction.c ../../firewire/srs-2/fw-transaction.c
--- kernel-2.6.26/linux-2.6.26.noarch/drivers/firewire/fw-transaction.c	2008-07-17 14:35:18.000000000 -0400
+++ ../../firewire/srs-2/fw-transaction.c	2008-07-17 15:22:05.000000000 -0400
@@ -298,6 +298,35 @@ fw_send_request(struct fw_card *card, st
 }
 EXPORT_SYMBOL(fw_send_request);
 
+static void
+send_request_sync_callback(struct fw_card *card, int rcode,
+			   void *payload, size_t length, void *data)
+{
+	struct fw_sync_transaction *t = data;
+
+	if (rcode == RCODE_COMPLETE && t->out_length
+	    && length <= t->out_length) {
+		memcpy(t->out_data, payload, length);
+		t->out_length = length;
+	} else
+		t->out_length = 0;
+	t->rcode = rcode;
+	complete(&t->done);
+}
+
+void
+fw_send_request_sync(struct fw_sync_transaction *t)
+{
+	init_completion(&t->done);
+	do {
+		fw_send_request(t->card, &t->transaction, t->tcode, t->node_id,
+				t->generation, t->speed, t->offset, t->in_data,
+				t->in_length, send_request_sync_callback, t);
+		wait_for_completion(&t->done);
+	} while (t->rcode == RCODE_BUSY && t->retries--);
+}
+EXPORT_SYMBOL(fw_send_request_sync);
+
 struct fw_phy_packet {
 	struct fw_packet packet;
 	struct completion done;
diff -rup kernel-2.6.26/linux-2.6.26.noarch/drivers/firewire/fw-transaction.h ../../firewire/srs-2/fw-transaction.h
--- kernel-2.6.26/linux-2.6.26.noarch/drivers/firewire/fw-transaction.h	2008-07-17 14:35:18.000000000 -0400
+++ ../../firewire/srs-2/fw-transaction.h	2008-07-17 15:19:56.000000000 -0400
@@ -424,6 +424,41 @@ struct fw_card_driver {
 int
 fw_core_initiate_bus_reset(struct fw_card *card, int short_reset);
 
+struct fw_sync_transaction {
+	/* internal use only */
+	struct fw_transaction transaction;
+	/* internal use only */
+	struct completion done;
+
+	/* input: card to send request from */
+	struct fw_card *card;
+	/* input: what to do */
+	int tcode;
+	/* input: what to do it to */
+	int node_id;
+	/* input: to tell if the request is still valid */
+	int generation;
+	/* input: how fast */
+	int speed;
+	/* input: where on node_id */
+	unsigned long long offset;
+	/* input: how many times to retry */
+	/* output: delta from initial value is how many times it tried */
+	int retries;
+
+	/* input: how much data is supplied (in bytes) */
+	size_t in_length;
+	/* input data */
+	__be32 *in_data;
+	/* input: how much output data can be stored (in bytes) */
+	/* output: how much data was delivered */
+	size_t out_length;
+	/* input: where to put output data */
+	__be32 *out_data;
+	/* output: response code for the request */
+	int rcode;
+};
+
 void
 fw_send_request(struct fw_card *card, struct fw_transaction *t,
 		int tcode, int node_id, int generation, int speed,
@@ -431,6 +466,8 @@ fw_send_request(struct fw_card *card, st
 		void *data, size_t length,
 		fw_transaction_callback_t callback, void *callback_data);
 
+void fw_send_request_sync(struct fw_sync_transaction *);
+
 int fw_cancel_transaction(struct fw_card *card,
 			  struct fw_transaction *transaction);
 



