From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: [PATCH] Cancel transaction after timeout.
Date: Sat, 19 Jan 2013 18:00:02 +0100
Message-Id: <1358614802-22588-1-git-send-email-stephan.gatzka@gmail.com>
In-Reply-To: <e89e21ae537c4999a5d668045aaf994b@kabelmail.de>
References: <e89e21ae537c4999a5d668045aaf994b@kabelmail.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: stefanr@s5r6.in-berlin.de

If bus resets occur during a running locked transaction, the whole
transaction state machine might deadlock. This patch cancels a
transaction if the transaction does not complete after a certain time.

Implemented by: Ralf Moder <ralf.moder@hbm.com>
Signed-off-by: Stephan Gatzka <stephan.gatzka@gmail.com>
---
 drivers/firewire/core-transaction.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/firewire/core-transaction.c b/drivers/firewire/core-transaction.c
index 28a94c7..d3c5ec6 100644
--- a/drivers/firewire/core-transaction.c
+++ b/drivers/firewire/core-transaction.c
@@ -422,13 +422,18 @@ int fw_run_transaction(struct fw_card *card, int tcode, int destination_id,
 {
 	struct transaction_callback_data d;
 	struct fw_transaction t;
+	unsigned long timeout;
+	unsigned long completed;
 
 	init_timer_on_stack(&t.split_timeout_timer);
 	init_completion(&d.done);
 	d.payload = payload;
 	fw_send_request(card, &t, tcode, destination_id, generation, speed,
 			offset, payload, length, transaction_callback, &d);
-	wait_for_completion(&d.done);
+	timeout = msecs_to_jiffies(100);
+	completed = wait_for_completion_timeout(&d.done, timeout);
+	if (!completed)
+		fw_cancel_transaction(card, &t);
 	destroy_timer_on_stack(&t.split_timeout_timer);
 
 	return d.rcode;
-- 
1.7.9.5




