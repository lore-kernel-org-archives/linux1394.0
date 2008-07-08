Date: Tue, 8 Jul 2008 14:42:12 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: [patch] fw_send_request_sync()
Message-ID: <20080708184212.GA30321@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

In the third version of my ISO resource management patch, I wrote
fw_send_request_sync(), then ended up not using it.  But it does make
some of the other code in the firewire stack cleaner, so here it is as
a separate patch.

Note that there's a functional change here, in that calls to
fw_send_request_sync() are automatically retried if they receive an rcode
of RCODE_BUSY.  I think that this is the right thing to do, but it *is* a
functional change. . .

Having a struct fw_sync_transaction for the parameters may not have
been the best design decision.  It cuts down on the parameters to
fw_send_request_sync(), but it makes the setup before the call rather
long-winded.  That's why the diffstat shows more lines added than
removed.

If read_rom() could be refactored to avoid having to fill out the structure
each time, it could actually be a performance win.  But that's a different
patch.

This is against the latest Fedora Rawhide kernel, but I won't guarantee there
isn't fuzz from me ripping out bits of the ISO resource patch.


Signed-off-by: Jay Fenlason <fenlason@redhat.com>

 fw-card.c        |   41 +++++++++++++++++------------------------
 fw-device.c      |   49 ++++++++++++++++---------------------------------
 fw-sbp2.c        |   54 +++++++++++++++++++++++++-----------------------------
 fw-transaction.c |   27 +++++++++++++++++++++++++++
 fw-transaction.h |   34 ++++++++++++++++++++++++++++++++++
 5 files changed, 119 insertions(+), 86 deletions(-)

diff -up ../../kernel/devel/kernel-2.6.25/linux-2.6.25.i686/drivers/firewire/fw-card.c ./fw-card.c
--- ../../kernel/devel/kernel-2.6.25/linux-2.6.25.i686/drivers/firewire/fw-card.c	2008-07-07 16:06:25.000000000 -0400
+++ ./fw-card.c	2008-07-08 14:00:16.000000000 -0400
@@ -198,27 +198,17 @@ struct bm_data {
 };
 
 static void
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
-static void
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
@@ -260,19 +250,22 @@ fw_card_bm_work(struct work_struct *work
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
@@ -281,7 +274,7 @@ fw_card_bm_work(struct work_struct *work
 			goto out;
 		}
 
-		if (bmd.rcode == RCODE_COMPLETE && bmd.old != 0x3f)
+		if (bmd.rcode == RCODE_COMPLETE && bmd_data != cpu_to_be32(0x3f))
 			/* Somebody else is BM, let them do the work. */
 			goto out;
 
diff -up ../../kernel/devel/kernel-2.6.25/linux-2.6.25.i686/drivers/firewire/fw-device.c ./fw-device.c
--- ../../kernel/devel/kernel-2.6.25/linux-2.6.25.i686/drivers/firewire/fw-device.c	2008-07-07 16:06:25.000000000 -0400
+++ ./fw-device.c	2008-07-08 14:00:16.000000000 -0400
@@ -381,46 +381,29 @@ static struct device_attribute fw_device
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
+	t.in_length = 0;
+	t.in_data = NULL;
+	t.out_length = sizeof(__be32);
+	t.out_data = &tmp;
+	fw_send_request_sync(&t);
+	if ( t.rcode == RCODE_COMPLETE )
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
diff -up ../../kernel/devel/kernel-2.6.25/linux-2.6.25.i686/drivers/firewire/fw-sbp2.c ./fw-sbp2.c
--- ../../kernel/devel/kernel-2.6.25/linux-2.6.25.i686/drivers/firewire/fw-sbp2.c	2008-07-07 16:06:25.000000000 -0400
+++ ./fw-sbp2.c	2008-07-08 14:00:16.000000000 -0400
@@ -606,25 +606,23 @@ sbp2_send_management_orb(struct sbp2_log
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
+	t.in_length = sizeof(z);
+	t.in_data = &z;
+	t.out_length = 0;
+	t.out_data = NULL;
+	fw_send_request_sync(&t);
 }
 
 static void
@@ -808,13 +806,6 @@ static void sbp2_target_put(struct sbp2_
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
@@ -834,17 +825,22 @@ complete_set_busy_timeout(struct fw_card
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
+	t.in_length = sizeof(busy_timeout);
+	t.in_data = &busy_timeout;
+	t.out_length = 0;
+	t.out_data = NULL;
+	fw_send_request_sync(&t);
 }
 
 static void sbp2_reconnect(struct work_struct *work);
diff -up ../../kernel/devel/kernel-2.6.25/linux-2.6.25.i686/drivers/firewire/fw-transaction.c ./fw-transaction.c
--- ../../kernel/devel/kernel-2.6.25/linux-2.6.25.i686/drivers/firewire/fw-transaction.c	2008-07-07 16:06:25.000000000 -0400
+++ ./fw-transaction.c	2008-07-08 14:10:11.000000000 -0400
@@ -295,6 +295,33 @@ fw_send_request(struct fw_card *card, st
 }
 EXPORT_SYMBOL(fw_send_request);
 
+void send_request_sync_callback (struct fw_card *card, int rcode,
+				 void *payload, size_t length, void *data)
+{
+	struct fw_sync_transaction *t = data;
+
+	if ( rcode == RCODE_COMPLETE && t->out_length && length <= t->out_length ) {
+		memcpy(t->out_data, payload, length);
+		t->out_length = length;
+	} else
+		t->out_length = 0;
+	t->rcode = rcode;
+	complete(&t->done);
+}
+
+void fw_send_request_sync ( struct fw_sync_transaction *t )
+{
+	init_completion(&t->done);
+	do {
+		fw_send_request(t->card, &t->transaction, t->tcode, t->node_id,
+				t->generation, t->speed, t->offset, t->in_data,
+				t->in_length, send_request_sync_callback, t);
+		wait_for_completion(&t->done);
+	} while (t->rcode == RCODE_BUSY);
+}
+EXPORT_SYMBOL(fw_send_request_sync);
+
+
 struct fw_phy_packet {
 	struct fw_packet packet;
 	struct completion done;
diff -up ../../kernel/devel/kernel-2.6.25/linux-2.6.25.i686/drivers/firewire/fw-transaction.h ./fw-transaction.h
--- ../../kernel/devel/kernel-2.6.25/linux-2.6.25.i686/drivers/firewire/fw-transaction.h	2008-07-07 16:06:25.000000000 -0400
+++ ./fw-transaction.h	2008-07-08 14:00:16.000000000 -0400
@@ -406,6 +406,38 @@ struct fw_card_driver {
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
@@ -413,6 +445,8 @@ fw_send_request(struct fw_card *card, st
 		void *data, size_t length,
 		fw_transaction_callback_t callback, void *callback_data);
 
+void fw_send_request_sync(struct fw_sync_transaction *);
+
 int fw_cancel_transaction(struct fw_card *card,
 			  struct fw_transaction *transaction);
 



