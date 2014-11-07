Message-ID: <1415375912.20018.9.camel@acrs-z800-1>
Subject: Re: [PATCH] Fix lockup in op_release() with outstanding transactions
From: "Christopher R. Baker" <cbaker@rec.ri.cmu.edu>
Date: Fri, 07 Nov 2014 10:58:32 -0500
In-Reply-To: <20141102162822.451a6d2d@kant>
References: <1414786095.5384.13.camel@NREC-014563>
	<20141102162822.451a6d2d@kant>
Content-Type: multipart/mixed; boundary="=-240CZ43l0wHsEKVHCp9Z"
Mime-Version: 1.0
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--=-240CZ43l0wHsEKVHCp9Z
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit

[...]
> 
> Therefore I tend to think that the preferrable approach would be to ensure
> that all transactions will be completed, naturally or by timeout.  There
> two ways to do that:
> 
>   - Start the timeout timer with a timeout sufficiently larger than
>     SPLIT_TIMEOUT before submitting the request to the OHCI.  When
>     receiving an AT-Req event with status "pending" before
>     receiving an AR-Resp, modify the timer with timeout = SPLIT_TIMEOUT.
> 
>     If a transaction times out before we got an AT-Req, call
>     card->driver->cancel_packet, then close the transaction.
[...]

As an update on this front:

This (fast and dirty) patch implements Stefan's first suggestion, has
been running for almost a week with my test setup, and has survived two
of the bus reset storms I mentioned.  I am working on something less
fast-and-dirty that clarifies that the timeout is now just a
"transaction timeout" that has "AT-Req" and "Split" states, and, at
least for the time being, will dev_err when an AT-Req timeout occurs,
but there will be no functional difference.

The first part disables the bypass-if-already-started logic in
start_split_transaction_timeout, and the second part simply invokes it
in fw_send_request immediately before calling
card->driver->send_request.  The net effect is that we always use the
SPLIT_TIMEOUT value, but it gets "re-upped" if a packet comes back
"pending".

Thoughts?

diff --git a/drivers/firewire/core-transaction.c b/drivers/firewire/core-transaction.c
index eb6935c..c3c5f79 100644
--- a/drivers/firewire/core-transaction.c
+++ b/drivers/firewire/core-transaction.c
@@ -162,7 +162,7 @@ static void start_split_transaction_timeout(struct fw_transaction *t,
 
 	spin_lock_irqsave(&card->lock, flags);
 
-	if (list_empty(&t->link) || WARN_ON(t->is_split_transaction)) {
+	if (list_empty(&t->link)) {
 		spin_unlock_irqrestore(&card->lock, flags);
 		return;
 	}
@@ -387,6 +387,8 @@ void fw_send_request(struct fw_card *card, struct fw_transaction *t, int tcode,
 
 	spin_unlock_irqrestore(&card->lock, flags);
 
+	start_split_transaction_timeout(t, card);
+
 	card->driver->send_request(card, &t->packet);
 }
 EXPORT_SYMBOL(fw_send_request);


--=-240CZ43l0wHsEKVHCp9Z
Content-Disposition: attachment;
	filename="always_start_transaction_timeout.diff"
Content-Type: text/x-patch; name="always_start_transaction_timeout.diff";
	charset="UTF-8"
Content-Transfer-Encoding: 7bit

diff --git a/drivers/firewire/core-transaction.c b/drivers/firewire/core-transaction.c
index eb6935c..c3c5f79 100644
--- a/drivers/firewire/core-transaction.c
+++ b/drivers/firewire/core-transaction.c
@@ -162,7 +162,7 @@ static void start_split_transaction_timeout(struct fw_transaction *t,
 
 	spin_lock_irqsave(&card->lock, flags);
 
-	if (list_empty(&t->link) || WARN_ON(t->is_split_transaction)) {
+	if (list_empty(&t->link)) {
 		spin_unlock_irqrestore(&card->lock, flags);
 		return;
 	}
@@ -387,6 +387,8 @@ void fw_send_request(struct fw_card *card, struct fw_transaction *t, int tcode,
 
 	spin_unlock_irqrestore(&card->lock, flags);
 
+	start_split_transaction_timeout(t, card);
+
 	card->driver->send_request(card, &t->packet);
 }
 EXPORT_SYMBOL(fw_send_request);

--=-240CZ43l0wHsEKVHCp9Z--




