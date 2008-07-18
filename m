Date: Fri, 18 Jul 2008 21:41:21 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [patch v2] fw_send_request_sync()
In-Reply-To: <487FCC5F.1030804@s5r6.in-berlin.de>
Message-ID: <tkrat.3ed174005422d656@s5r6.in-berlin.de>
References: <20080717194730.GA30531@redhat.com>
	<487FCC5F.1030804@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Subject: firewire: fw_send_request_sync() addendum

Removes struct fw_sync_transaction and the as yet ununsed retry loop.
Calls the function fw_run_transaction().

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/fw-card.c        |   42 ++++++-------------
 drivers/firewire/fw-device.c      |   25 +++--------
 drivers/firewire/fw-sbp2.c        |   44 +++++---------------
 drivers/firewire/fw-transaction.c |   65 +++++++++++++++++-------------
 drivers/firewire/fw-transaction.h |   44 ++------------------
 5 files changed, 78 insertions(+), 142 deletions(-)


Module file size in bytes
(baseline/ fw_send_request_sync/ fw_send_request_sync with addendum):

firewire-core.ko, i586       44012 /   44449 (+437) /   44253 (+241)
firewire-sbp2.ko, i586       19246 /   18906 (-340) /   18693 (-553)

firewire-core.ko, x86-64     56379 /   56816 (+437) /   56572 (+193)
firewire-sbp2.ko, x86-64     23857 /   23310 (-547) /   22969 (-888)

diffstat of patch "fw_send_request_sync()":
 drivers/firewire/fw-card.c        |   54 ++++++++++------------------
 drivers/firewire/fw-device.c      |   50 +++++++++-----------------
 drivers/firewire/fw-sbp2.c        |   56 ++++++++++++++----------------
 drivers/firewire/fw-transaction.c |   29 +++++++++++++++
 drivers/firewire/fw-transaction.h |   37 +++++++++++++++++++
 5 files changed, 129 insertions(+), 97 deletions(-)

diffstat of patch "fw_send_request_sync()" and addendum combined:
 drivers/firewire/fw-card.c        |   56 +++++++-----------------------
 drivers/firewire/fw-device.c      |   37 +++----------------
 drivers/firewire/fw-sbp2.c        |   46 ++++++------------------
 drivers/firewire/fw-transaction.c |   48 +++++++++++++++++++++++--
 drivers/firewire/fw-transaction.h |    9 +++-
 5 files changed, 82 insertions(+), 114 deletions(-)


Index: linux/drivers/firewire/fw-card.c
===================================================================
--- linux.orig/drivers/firewire/fw-card.c
+++ linux/drivers/firewire/fw-card.c
@@ -196,11 +196,9 @@ fw_card_bm_work(struct work_struct *work
 	struct fw_device *root_device;
 	struct fw_node *root_node, *local_node;
 	unsigned long flags;
-	int root_id, new_root_id, irm_id, gap_count, generation, grace;
+	int root_id, new_root_id, irm_id, gap_count, generation, grace, rcode;
 	bool do_reset = false;
-	struct fw_sync_transaction bmd;
-	__be32 bmd_lock[2];
-	__be32 bmd_data;
+	__be32 lock_data[2];
 
 	spin_lock_irqsave(&card->lock, flags);
 	local_node = card->local_node;
@@ -242,38 +240,28 @@ fw_card_bm_work(struct work_struct *work
 			goto pick_me;
 		}
 
-		bmd_lock[0] = cpu_to_be32(0x3f);
-		bmd_lock[1] = cpu_to_be32(local_node->node_id);
-		bmd.card = card;
-		bmd.tcode = TCODE_LOCK_COMPARE_SWAP;
-		bmd.node_id = irm_id;
-		bmd.generation = generation;
-		bmd.speed = SCODE_100;
-		bmd.offset = CSR_REGISTER_BASE + CSR_BUS_MANAGER_ID;
-		bmd.retries = 0;
-		bmd.in_length = sizeof(bmd_lock);
-		bmd.in_data = &bmd_lock[0];
-		bmd.out_length = 4;
-		bmd.out_data = &bmd_data;
+		lock_data[0] = cpu_to_be32(0x3f);
+		lock_data[1] = cpu_to_be32(local_node->node_id);
 
 		spin_unlock_irqrestore(&card->lock, flags);
 
-		fw_send_request_sync(&bmd);
-		if (bmd.rcode == RCODE_GENERATION) {
-			/*
-			 * Another bus reset happened. Just return,
-			 * the BM work has been rescheduled.
-			 */
+		rcode = fw_run_transaction(card, TCODE_LOCK_COMPARE_SWAP,
+				irm_id, generation, SCODE_100,
+				CSR_REGISTER_BASE + CSR_BUS_MANAGER_ID,
+				lock_data, sizeof(lock_data));
+
+		if (rcode == RCODE_GENERATION)
+			/* Another bus reset, BM work has been rescheduled. */
 			goto out;
-		}
 
-		if (bmd.rcode == RCODE_COMPLETE
-		    && bmd_data != cpu_to_be32(0x3f))
+		if (rcode == RCODE_COMPLETE &&
+		    lock_data[0] != cpu_to_be32(0x3f))
 			/* Somebody else is BM, let them do the work. */
 			goto out;
 
 		spin_lock_irqsave(&card->lock, flags);
-		if (bmd.rcode != RCODE_COMPLETE) {
+
+		if (rcode != RCODE_COMPLETE) {
 			/*
 			 * The lock request failed, maybe the IRM
 			 * isn't really IRM capable after all. Let's
Index: linux/drivers/firewire/fw-device.c
===================================================================
--- linux.orig/drivers/firewire/fw-device.c
+++ linux/drivers/firewire/fw-device.c
@@ -384,27 +384,18 @@ static struct device_attribute fw_device
 static int
 read_rom(struct fw_device *device, int generation, int index, u32 *data)
 {
-	struct fw_sync_transaction t;
-	__be32 tmp;
+	int rcode;
 
-	t.card = device->card;
-	t.tcode = TCODE_READ_QUADLET_REQUEST;
-	t.generation = generation;
 	/* device->node_id, accessed below, must not be older than generation */
 	smp_rmb();
-	t.node_id = device->node_id;
-	t.speed = device->max_speed;
-	t.offset = (CSR_REGISTER_BASE | CSR_CONFIG_ROM) + index * 4;
-	t.retries = 0;
-	t.in_length = 0;
-	t.in_data = NULL;
-	t.out_length = sizeof(__be32);
-	t.out_data = &tmp;
-	fw_send_request_sync(&t);
-	if (t.rcode == RCODE_COMPLETE)
-		*data = be32_to_cpu(tmp);
 
-	return t.rcode;
+	rcode = fw_run_transaction(device->card, TCODE_READ_QUADLET_REQUEST,
+			device->node_id, generation, device->max_speed,
+			(CSR_REGISTER_BASE | CSR_CONFIG_ROM) + index * 4,
+			data, 4);
+	*data = be32_to_cpu((__be32)*data);
+
+	return rcode;
 }
 
 #define READ_BIB_ROM_SIZE	256
Index: linux/drivers/firewire/fw-sbp2.c
===================================================================
--- linux.orig/drivers/firewire/fw-sbp2.c
+++ linux/drivers/firewire/fw-sbp2.c
@@ -624,21 +624,12 @@ sbp2_send_management_orb(struct sbp2_log
 static void sbp2_agent_reset(struct sbp2_logical_unit *lu)
 {
 	struct fw_device *device = fw_device(lu->tgt->unit->device.parent);
-	struct fw_sync_transaction t;
-	static __be32 z;
+	__be32 d = 0;
 
-	t.card = device->card;
-	t.tcode = TCODE_WRITE_QUADLET_REQUEST;
-	t.node_id = lu->tgt->node_id;
-	t.generation = lu->generation;
-	t.speed = device->max_speed;
-	t.offset = lu->command_block_agent_address + SBP2_AGENT_RESET;
-	t.retries = 0;
-	t.in_length = sizeof(z);
-	t.in_data = &z;
-	t.out_length = 0;
-	t.out_data = NULL;
-	fw_send_request_sync(&t);
+	fw_run_transaction(device->card, TCODE_WRITE_QUADLET_REQUEST,
+			   lu->tgt->node_id, lu->generation, device->max_speed,
+			   lu->command_block_agent_address + SBP2_AGENT_RESET,
+			   &d, sizeof(d));
 }
 
 static void
@@ -652,7 +643,7 @@ static void sbp2_agent_reset_no_wait(str
 {
 	struct fw_device *device = fw_device(lu->tgt->unit->device.parent);
 	struct fw_transaction *t;
-	static u32 z;
+	static __be32 d;
 
 	t = kmalloc(sizeof(*t), GFP_ATOMIC);
 	if (t == NULL)
@@ -661,7 +652,7 @@ static void sbp2_agent_reset_no_wait(str
 	fw_send_request(device->card, t, TCODE_WRITE_QUADLET_REQUEST,
 			lu->tgt->node_id, lu->generation, device->max_speed,
 			lu->command_block_agent_address + SBP2_AGENT_RESET,
-			&z, sizeof(z), complete_agent_reset_write_no_wait, t);
+			&d, sizeof(d), complete_agent_reset_write_no_wait, t);
 }
 
 static void sbp2_set_generation(struct sbp2_logical_unit *lu, int generation)
@@ -841,23 +832,12 @@ static void sbp2_target_put(struct sbp2_
 static void sbp2_set_busy_timeout(struct sbp2_logical_unit *lu)
 {
 	struct fw_device *device = fw_device(lu->tgt->unit->device.parent);
-	struct fw_sync_transaction t;
-	static __be32 busy_timeout;
+	__be32 d = cpu_to_be32(SBP2_CYCLE_LIMIT | SBP2_RETRY_LIMIT);
 
-	busy_timeout = cpu_to_be32(SBP2_CYCLE_LIMIT | SBP2_RETRY_LIMIT);
-
-	t.card = device->card;
-	t.tcode = TCODE_WRITE_QUADLET_REQUEST;
-	t.node_id = lu->tgt->node_id;
-	t.generation = lu->generation;
-	t.speed = device->max_speed;
-	t.offset = CSR_REGISTER_BASE + CSR_BUSY_TIMEOUT;
-	t.retries = 0;
-	t.in_length = sizeof(busy_timeout);
-	t.in_data = &busy_timeout;
-	t.out_length = 0;
-	t.out_data = NULL;
-	fw_send_request_sync(&t);
+	fw_run_transaction(device->card, TCODE_WRITE_QUADLET_REQUEST,
+			   lu->tgt->node_id, lu->generation, device->max_speed,
+			   CSR_REGISTER_BASE + CSR_BUSY_TIMEOUT,
+			   &d, sizeof(d));
 }
 
 static void sbp2_reconnect(struct work_struct *work);
Index: linux/drivers/firewire/fw-transaction.c
===================================================================
--- linux.orig/drivers/firewire/fw-transaction.c
+++ linux/drivers/firewire/fw-transaction.c
@@ -246,7 +246,7 @@ fw_fill_request(struct fw_packet *packet
  */
 void
 fw_send_request(struct fw_card *card, struct fw_transaction *t,
-		int tcode, int node_id, int generation, int speed,
+		int tcode, int destination_id, int generation, int speed,
 		unsigned long long offset,
 		void *payload, size_t length,
 		fw_transaction_callback_t callback, void *callback_data)
@@ -278,13 +278,14 @@ fw_send_request(struct fw_card *card, st
 	card->current_tlabel = (card->current_tlabel + 1) & 0x1f;
 	card->tlabel_mask |= (1 << tlabel);
 
-	t->node_id = node_id;
+	t->node_id = destination_id;
 	t->tlabel = tlabel;
 	t->callback = callback;
 	t->callback_data = callback_data;
 
-	fw_fill_request(&t->packet, tcode, t->tlabel, node_id, card->node_id,
-			generation, speed, offset, payload, length);
+	fw_fill_request(&t->packet, tcode, t->tlabel,
+			destination_id, card->node_id, generation,
+			speed, offset, payload, length);
 	t->packet.callback = transmit_complete_callback;
 
 	list_add_tail(&t->link, &card->transaction_list);
@@ -295,34 +296,44 @@ fw_send_request(struct fw_card *card, st
 }
 EXPORT_SYMBOL(fw_send_request);
 
-static void
-send_request_sync_callback(struct fw_card *card, int rcode,
-			   void *payload, size_t length, void *data)
+struct transaction_callback_data {
+	struct completion done;
+	void *payload;
+	int rcode;
+};
+
+static void transaction_callback(struct fw_card *card, int rcode,
+				 void *payload, size_t length, void *data)
 {
-	struct fw_sync_transaction *t = data;
+	struct transaction_callback_data *d = data;
 
-	if (rcode == RCODE_COMPLETE && t->out_length
-	    && length <= t->out_length) {
-		memcpy(t->out_data, payload, length);
-		t->out_length = length;
-	} else
-		t->out_length = 0;
-	t->rcode = rcode;
-	complete(&t->done);
+	if (rcode == RCODE_COMPLETE)
+		memcpy(d->payload, payload, length);
+	d->rcode = rcode;
+	complete(&d->done);
 }
 
-void
-fw_send_request_sync(struct fw_sync_transaction *t)
-{
-	init_completion(&t->done);
-	do {
-		fw_send_request(t->card, &t->transaction, t->tcode, t->node_id,
-				t->generation, t->speed, t->offset, t->in_data,
-				t->in_length, send_request_sync_callback, t);
-		wait_for_completion(&t->done);
-	} while (t->rcode == RCODE_BUSY && t->retries--);
+/**
+ * fw_run_transaction - send request and sleep until transaction is completed
+ *
+ * Returns the RCODE.
+ */
+int fw_run_transaction(struct fw_card *card, int tcode, int destination_id,
+		int generation, int speed, unsigned long long offset,
+		void *data, size_t length)
+{
+	struct transaction_callback_data d;
+	struct fw_transaction t;
+
+	init_completion(&d.done);
+	d.payload = data;
+	fw_send_request(card, &t, tcode, destination_id, generation, speed,
+			offset, data, length, transaction_callback, &d);
+	wait_for_completion(&d.done);
+
+	return d.rcode;
 }
-EXPORT_SYMBOL(fw_send_request_sync);
+EXPORT_SYMBOL(fw_run_transaction);
 
 struct fw_phy_packet {
 	struct fw_packet packet;
Index: linux/drivers/firewire/fw-transaction.h
===================================================================
--- linux.orig/drivers/firewire/fw-transaction.h
+++ linux/drivers/firewire/fw-transaction.h
@@ -433,49 +433,15 @@ struct fw_card_driver {
 int
 fw_core_initiate_bus_reset(struct fw_card *card, int short_reset);
 
-struct fw_sync_transaction {
-	/* internal use only */
-	struct fw_transaction transaction;
-	/* internal use only */
-	struct completion done;
-
-	/* input: card to send request from */
-	struct fw_card *card;
-	/* input: what to do */
-	int tcode;
-	/* input: what to do it to */
-	int node_id;
-	/* input: to tell if the request is still valid */
-	int generation;
-	/* input: how fast */
-	int speed;
-	/* input: where on node_id */
-	unsigned long long offset;
-	/* input: how many times to retry */
-	/* output: delta from initial value is how many times it tried */
-	int retries;
-
-	/* input: how much data is supplied (in bytes) */
-	size_t in_length;
-	/* input data */
-	__be32 *in_data;
-	/* input: how much output data can be stored (in bytes) */
-	/* output: how much data was delivered */
-	size_t out_length;
-	/* input: where to put output data */
-	__be32 *out_data;
-	/* output: response code for the request */
-	int rcode;
-};
-
 void
 fw_send_request(struct fw_card *card, struct fw_transaction *t,
-		int tcode, int node_id, int generation, int speed,
-		unsigned long long offset,
-		void *data, size_t length,
+		int tcode, int destination_id, int generation, int speed,
+		unsigned long long offset, void *data, size_t length,
 		fw_transaction_callback_t callback, void *callback_data);
 
-void fw_send_request_sync(struct fw_sync_transaction *);
+int fw_run_transaction(struct fw_card *card, int tcode, int destination_id,
+		       int generation, int speed, unsigned long long offset,
+		       void *data, size_t length);
 
 int fw_cancel_transaction(struct fw_card *card,
 			  struct fw_transaction *transaction);

-- 
Stefan Richter
-=====-==--- -=== =--=-
http://arcgraph.de/sr/




