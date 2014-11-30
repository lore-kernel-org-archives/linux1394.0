Message-ID: <1417365300.15043.4.camel@NREC-014563>
Subject: Re: [PATCH] Fix lockup in op_release() with outstanding transactions
From: "Christopher R. Baker" <cbaker@rec.ri.cmu.edu>
Date: Sun, 30 Nov 2014 11:35:00 -0500
In-Reply-To: <1415375912.20018.9.camel@acrs-z800-1>
References: <1414786095.5384.13.camel@NREC-014563>
	<20141102162822.451a6d2d@kant> <1415375912.20018.9.camel@acrs-z800-1>
Content-Type: multipart/mixed; boundary="=-CMhsfrFzWAqyFlUpS/HQ"
Mime-Version: 1.0
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--=-CMhsfrFzWAqyFlUpS/HQ
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit

I have attached an updated patch that more cleanly updates the timeout
handing logic in core-transaction.  There was leakage into other files
pertaining to renaming split_transaction_timeout and
is_split_transaction members.

Otherwise, this patch has been deployed and working well on my systems
for most of November with no recurrences of my kernel-side lockup
problems.

The only outstanding item here is marked with a "TODO" and pertains to
the determination of the timeout to assign before we get the AT-Req
interrupt.

Thoughts?

diff --git a/drivers/firewire/core-transaction.c b/drivers/firewire/core-transaction.c
index eb6935c..2d1a2bd 100644
--- a/drivers/firewire/core-transaction.c
+++ b/drivers/firewire/core-transaction.c
@@ -74,15 +74,6 @@
 #define PHY_CONFIG_ROOT_ID(node_id)	((((node_id) & 0x3f) << 24) | (1 << 23))
 #define PHY_IDENTIFIER(id)		((id) << 30)
 
-/* returns 0 if the split timeout handler is already running */
-static int try_cancel_split_timeout(struct fw_transaction *t)
-{
-	if (t->is_split_transaction)
-		return del_timer(&t->split_timeout_timer);
-	else
-		return 1;
-}
-
 static int close_transaction(struct fw_transaction *transaction,
 			     struct fw_card *card, int rcode)
 {
@@ -92,7 +83,7 @@ static int close_transaction(struct fw_transaction *transaction,
 	spin_lock_irqsave(&card->lock, flags);
 	list_for_each_entry(t, &card->transaction_list, link) {
 		if (t == transaction) {
-			if (!try_cancel_split_timeout(t)) {
+			if (!del_timer(&t->transaction_timeout_timer)) {
 				spin_unlock_irqrestore(&card->lock, flags);
 				goto timed_out;
 			}
@@ -137,7 +128,7 @@ int fw_cancel_transaction(struct fw_card *card,
 }
 EXPORT_SYMBOL(fw_cancel_transaction);
 
-static void split_transaction_timeout_callback(unsigned long data)
+static void transaction_timeout_callback(unsigned long data)
 {
 	struct fw_transaction *t = (struct fw_transaction *)data;
 	struct fw_card *card = t->card;
@@ -152,24 +143,38 @@ static void split_transaction_timeout_callback(unsigned long data)
 	card->tlabel_mask &= ~(1ULL << t->tlabel);
 	spin_unlock_irqrestore(&card->lock, flags);
 
+	fw_err(card, "Transaction timeout from state %d\n",t->ack_timeout_state);
+
 	t->callback(card, RCODE_CANCELLED, NULL, 0, t->callback_data);
 }
 
-static void start_split_transaction_timeout(struct fw_transaction *t,
-					    struct fw_card *card)
+static void update_transaction_timeout(struct fw_transaction *t,
+                                       struct fw_card *card)
 {
 	unsigned long flags;
+	unsigned int current_timeout_jiffies;
 
 	spin_lock_irqsave(&card->lock, flags);
 
-	if (list_empty(&t->link) || WARN_ON(t->is_split_transaction)) {
+	if (list_empty(&t->link)) {
 		spin_unlock_irqrestore(&card->lock, flags);
 		return;
 	}
 
-	t->is_split_transaction = true;
-	mod_timer(&t->split_timeout_timer,
-		  jiffies + card->split_timeout_jiffies);
+	if(t->ack_timeout_state == ACK_PENDING)
+	{
+		current_timeout_jiffies = card->split_timeout_jiffies;
+	}
+	else
+	{
+		/* TODO: configurate the timeout for AT_Req
+		 * FORNOW: 1 second
+		 */
+		current_timeout_jiffies = HZ;
+	}
+
+	mod_timer(&t->transaction_timeout_timer,
+	          jiffies + current_timeout_jiffies);
 
 	spin_unlock_irqrestore(&card->lock, flags);
 }
@@ -185,7 +190,8 @@ static void transmit_complete_callback(struct fw_packet *packet,
 		close_transaction(t, card, RCODE_COMPLETE);
 		break;
 	case ACK_PENDING:
-		start_split_transaction_timeout(t, card);
+		t->ack_timeout_state = ACK_PENDING;
+		update_transaction_timeout(t,card);
 		break;
 	case ACK_BUSY_X:
 	case ACK_BUSY_A:
@@ -372,9 +378,9 @@ void fw_send_request(struct fw_card *card, struct fw_transaction *t, int tcode,
 	t->node_id = destination_id;
 	t->tlabel = tlabel;
 	t->card = card;
-	t->is_split_transaction = false;
-	setup_timer(&t->split_timeout_timer,
-		    split_transaction_timeout_callback, (unsigned long)t);
+	t->ack_timeout_state = 0;
+	setup_timer(&t->transaction_timeout_timer,
+              transaction_timeout_callback, (unsigned long)t);
 	t->callback = callback;
 	t->callback_data = callback_data;
 
@@ -387,6 +393,8 @@ void fw_send_request(struct fw_card *card, struct fw_transaction *t, int tcode,
 
 	spin_unlock_irqrestore(&card->lock, flags);
 
+	update_transaction_timeout(t, card);
+
 	card->driver->send_request(card, &t->packet);
 }
 EXPORT_SYMBOL(fw_send_request);
@@ -423,13 +431,13 @@ int fw_run_transaction(struct fw_card *card, int tcode, int destination_id,
 	struct transaction_callback_data d;
 	struct fw_transaction t;
 
-	init_timer_on_stack(&t.split_timeout_timer);
+	init_timer_on_stack(&t.transaction_timeout_timer);
 	init_completion(&d.done);
 	d.payload = payload;
 	fw_send_request(card, &t, tcode, destination_id, generation, speed,
 			offset, payload, length, transaction_callback, &d);
 	wait_for_completion(&d.done);
-	destroy_timer_on_stack(&t.split_timeout_timer);
+	destroy_timer_on_stack(&t.transaction_timeout_timer);
 
 	return d.rcode;
 }
@@ -952,7 +960,7 @@ void fw_core_handle_response(struct fw_card *card, struct fw_packet *p)
 	spin_lock_irqsave(&card->lock, flags);
 	list_for_each_entry(t, &card->transaction_list, link) {
 		if (t->node_id == source && t->tlabel == tlabel) {
-			if (!try_cancel_split_timeout(t)) {
+			if (!del_timer(&t->transaction_timeout_timer)) {
 				spin_unlock_irqrestore(&card->lock, flags);
 				goto timed_out;
 			}
diff --git a/drivers/staging/fwserial/fwserial.c b/drivers/staging/fwserial/fwserial.c
index 384758b..fe728a1 100644
--- a/drivers/staging/fwserial/fwserial.c
+++ b/drivers/staging/fwserial/fwserial.c
@@ -221,7 +221,7 @@ static void fwtty_txn_constructor(void *this)
 {
 	struct fwtty_transaction *txn = this;
 
-	init_timer(&txn->fw_txn.split_timeout_timer);
+	init_timer(&txn->fw_txn.transaction_timeout_timer);
 }
 
 static void fwtty_common_callback(struct fw_card *card, int rcode,
diff --git a/include/linux/firewire.h b/include/linux/firewire.h
index d4b7683..41d5cb8 100644
--- a/include/linux/firewire.h
+++ b/include/linux/firewire.h
@@ -317,8 +317,8 @@ struct fw_transaction {
 	int tlabel;
 	struct list_head link;
 	struct fw_card *card;
-	bool is_split_transaction;
-	struct timer_list split_timeout_timer;
+	int ack_timeout_state; /* 0 = submitted, use ACK_XXX for other states */
+	struct timer_list transaction_timeout_timer;
 
 	struct fw_packet packet;
 


On Fri, 2014-11-07 at 10:58 -0500, Christopher R. Baker wrote:
> [...]
> > 
> > Therefore I tend to think that the preferrable approach would be to ensure
> > that all transactions will be completed, naturally or by timeout.  There
> > two ways to do that:
> > 
> >   - Start the timeout timer with a timeout sufficiently larger than
> >     SPLIT_TIMEOUT before submitting the request to the OHCI.  When
> >     receiving an AT-Req event with status "pending" before
> >     receiving an AR-Resp, modify the timer with timeout = SPLIT_TIMEOUT.
> > 
> >     If a transaction times out before we got an AT-Req, call
> >     card->driver->cancel_packet, then close the transaction.
> [...]
> 
> As an update on this front:
> 
> This (fast and dirty) patch implements Stefan's first suggestion, has
> been running for almost a week with my test setup, and has survived two
> of the bus reset storms I mentioned.  I am working on something less
> fast-and-dirty that clarifies that the timeout is now just a
> "transaction timeout" that has "AT-Req" and "Split" states, and, at
> least for the time being, will dev_err when an AT-Req timeout occurs,
> but there will be no functional difference.
> 
> The first part disables the bypass-if-already-started logic in
> start_split_transaction_timeout, and the second part simply invokes it
> in fw_send_request immediately before calling
> card->driver->send_request.  The net effect is that we always use the
> SPLIT_TIMEOUT value, but it gets "re-upped" if a packet comes back
> "pending".
> 
> Thoughts?
> 
> diff --git a/drivers/firewire/core-transaction.c b/drivers/firewire/core-transaction.c
> index eb6935c..c3c5f79 100644
> --- a/drivers/firewire/core-transaction.c
> +++ b/drivers/firewire/core-transaction.c
> @@ -162,7 +162,7 @@ static void start_split_transaction_timeout(struct fw_transaction *t,
>  
>  	spin_lock_irqsave(&card->lock, flags);
>  
> -	if (list_empty(&t->link) || WARN_ON(t->is_split_transaction)) {
> +	if (list_empty(&t->link)) {
>  		spin_unlock_irqrestore(&card->lock, flags);
>  		return;
>  	}
> @@ -387,6 +387,8 @@ void fw_send_request(struct fw_card *card, struct fw_transaction *t, int tcode,
>  
>  	spin_unlock_irqrestore(&card->lock, flags);
>  
> +	start_split_transaction_timeout(t, card);
> +
>  	card->driver->send_request(card, &t->packet);
>  }
>  EXPORT_SYMBOL(fw_send_request);
> 
> ------------------------------------------------------------------------------
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel


--=-CMhsfrFzWAqyFlUpS/HQ
Content-Disposition: attachment;
	filename="always_start_transaction_timeout.diff"
Content-Type: text/x-patch; name="always_start_transaction_timeout.diff";
	charset="UTF-8"
Content-Transfer-Encoding: 7bit

diff --git a/drivers/firewire/core-transaction.c b/drivers/firewire/core-transaction.c
index eb6935c..2d1a2bd 100644
--- a/drivers/firewire/core-transaction.c
+++ b/drivers/firewire/core-transaction.c
@@ -74,15 +74,6 @@
 #define PHY_CONFIG_ROOT_ID(node_id)	((((node_id) & 0x3f) << 24) | (1 << 23))
 #define PHY_IDENTIFIER(id)		((id) << 30)
 
-/* returns 0 if the split timeout handler is already running */
-static int try_cancel_split_timeout(struct fw_transaction *t)
-{
-	if (t->is_split_transaction)
-		return del_timer(&t->split_timeout_timer);
-	else
-		return 1;
-}
-
 static int close_transaction(struct fw_transaction *transaction,
 			     struct fw_card *card, int rcode)
 {
@@ -92,7 +83,7 @@ static int close_transaction(struct fw_transaction *transaction,
 	spin_lock_irqsave(&card->lock, flags);
 	list_for_each_entry(t, &card->transaction_list, link) {
 		if (t == transaction) {
-			if (!try_cancel_split_timeout(t)) {
+			if (!del_timer(&t->transaction_timeout_timer)) {
 				spin_unlock_irqrestore(&card->lock, flags);
 				goto timed_out;
 			}
@@ -137,7 +128,7 @@ int fw_cancel_transaction(struct fw_card *card,
 }
 EXPORT_SYMBOL(fw_cancel_transaction);
 
-static void split_transaction_timeout_callback(unsigned long data)
+static void transaction_timeout_callback(unsigned long data)
 {
 	struct fw_transaction *t = (struct fw_transaction *)data;
 	struct fw_card *card = t->card;
@@ -152,24 +143,38 @@ static void split_transaction_timeout_callback(unsigned long data)
 	card->tlabel_mask &= ~(1ULL << t->tlabel);
 	spin_unlock_irqrestore(&card->lock, flags);
 
+	fw_err(card, "Transaction timeout from state %d\n",t->ack_timeout_state);
+
 	t->callback(card, RCODE_CANCELLED, NULL, 0, t->callback_data);
 }
 
-static void start_split_transaction_timeout(struct fw_transaction *t,
-					    struct fw_card *card)
+static void update_transaction_timeout(struct fw_transaction *t,
+                                       struct fw_card *card)
 {
 	unsigned long flags;
+	unsigned int current_timeout_jiffies;
 
 	spin_lock_irqsave(&card->lock, flags);
 
-	if (list_empty(&t->link) || WARN_ON(t->is_split_transaction)) {
+	if (list_empty(&t->link)) {
 		spin_unlock_irqrestore(&card->lock, flags);
 		return;
 	}
 
-	t->is_split_transaction = true;
-	mod_timer(&t->split_timeout_timer,
-		  jiffies + card->split_timeout_jiffies);
+	if(t->ack_timeout_state == ACK_PENDING)
+	{
+		current_timeout_jiffies = card->split_timeout_jiffies;
+	}
+	else
+	{
+		/* TODO: configurate the timeout for AT_Req
+		 * FORNOW: 1 second
+		 */
+		current_timeout_jiffies = HZ;
+	}
+
+	mod_timer(&t->transaction_timeout_timer,
+	          jiffies + current_timeout_jiffies);
 
 	spin_unlock_irqrestore(&card->lock, flags);
 }
@@ -185,7 +190,8 @@ static void transmit_complete_callback(struct fw_packet *packet,
 		close_transaction(t, card, RCODE_COMPLETE);
 		break;
 	case ACK_PENDING:
-		start_split_transaction_timeout(t, card);
+		t->ack_timeout_state = ACK_PENDING;
+		update_transaction_timeout(t,card);
 		break;
 	case ACK_BUSY_X:
 	case ACK_BUSY_A:
@@ -372,9 +378,9 @@ void fw_send_request(struct fw_card *card, struct fw_transaction *t, int tcode,
 	t->node_id = destination_id;
 	t->tlabel = tlabel;
 	t->card = card;
-	t->is_split_transaction = false;
-	setup_timer(&t->split_timeout_timer,
-		    split_transaction_timeout_callback, (unsigned long)t);
+	t->ack_timeout_state = 0;
+	setup_timer(&t->transaction_timeout_timer,
+              transaction_timeout_callback, (unsigned long)t);
 	t->callback = callback;
 	t->callback_data = callback_data;
 
@@ -387,6 +393,8 @@ void fw_send_request(struct fw_card *card, struct fw_transaction *t, int tcode,
 
 	spin_unlock_irqrestore(&card->lock, flags);
 
+	update_transaction_timeout(t, card);
+
 	card->driver->send_request(card, &t->packet);
 }
 EXPORT_SYMBOL(fw_send_request);
@@ -423,13 +431,13 @@ int fw_run_transaction(struct fw_card *card, int tcode, int destination_id,
 	struct transaction_callback_data d;
 	struct fw_transaction t;
 
-	init_timer_on_stack(&t.split_timeout_timer);
+	init_timer_on_stack(&t.transaction_timeout_timer);
 	init_completion(&d.done);
 	d.payload = payload;
 	fw_send_request(card, &t, tcode, destination_id, generation, speed,
 			offset, payload, length, transaction_callback, &d);
 	wait_for_completion(&d.done);
-	destroy_timer_on_stack(&t.split_timeout_timer);
+	destroy_timer_on_stack(&t.transaction_timeout_timer);
 
 	return d.rcode;
 }
@@ -952,7 +960,7 @@ void fw_core_handle_response(struct fw_card *card, struct fw_packet *p)
 	spin_lock_irqsave(&card->lock, flags);
 	list_for_each_entry(t, &card->transaction_list, link) {
 		if (t->node_id == source && t->tlabel == tlabel) {
-			if (!try_cancel_split_timeout(t)) {
+			if (!del_timer(&t->transaction_timeout_timer)) {
 				spin_unlock_irqrestore(&card->lock, flags);
 				goto timed_out;
 			}
diff --git a/drivers/staging/fwserial/fwserial.c b/drivers/staging/fwserial/fwserial.c
index 384758b..fe728a1 100644
--- a/drivers/staging/fwserial/fwserial.c
+++ b/drivers/staging/fwserial/fwserial.c
@@ -221,7 +221,7 @@ static void fwtty_txn_constructor(void *this)
 {
 	struct fwtty_transaction *txn = this;
 
-	init_timer(&txn->fw_txn.split_timeout_timer);
+	init_timer(&txn->fw_txn.transaction_timeout_timer);
 }
 
 static void fwtty_common_callback(struct fw_card *card, int rcode,
diff --git a/include/linux/firewire.h b/include/linux/firewire.h
index d4b7683..41d5cb8 100644
--- a/include/linux/firewire.h
+++ b/include/linux/firewire.h
@@ -317,8 +317,8 @@ struct fw_transaction {
 	int tlabel;
 	struct list_head link;
 	struct fw_card *card;
-	bool is_split_transaction;
-	struct timer_list split_timeout_timer;
+	int ack_timeout_state; /* 0 = submitted, use ACK_XXX for other states */
+	struct timer_list transaction_timeout_timer;
 
 	struct fw_packet packet;
 

--=-CMhsfrFzWAqyFlUpS/HQ--




