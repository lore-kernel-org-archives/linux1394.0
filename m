Date: Wed, 28 Apr 2010 00:34:40 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] Fixed tlabel exhaustion problem
In-Reply-To: <tkrat.8eeb0b79f1d1484e@s5r6.in-berlin.de>
Message-ID: <tkrat.611b867cc09155d6@s5r6.in-berlin.de>
References: <1272065245-10192-1-git-send-email-phurley@charter.net> 
	<4BD24127.7010106@s5r6.in-berlin.de> <1272111699.3190.2504.camel@thor>
	<4BD2F237.8060004@s5r6.in-berlin.de> <4BD68D14.2080108@ladisch.de>
	<tkrat.ce7a5bfa736c4575@s5r6.in-berlin.de>
	<tkrat.8eeb0b79f1d1484e@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

> [There]
>> were lockdep complaints about missing annotations of a few stack-allocated
>> struct fw_transaction instances
> 
> I could add the following hunk to your patch before commit, if no other
> issue or update shows up.

--- a/drivers/firewire/core-transaction.c
+++ b/drivers/firewire/core-transaction.c
@@ -361,11 +385,13 @@ int fw_run_transaction(struct fw_card *c
 	struct transaction_callback_data d;
 	struct fw_transaction t;
 
+	init_timer_on_stack(&t.split_timeout_timer);
 	init_completion(&d.done);
 	d.payload = payload;
 	fw_send_request(card, &t, tcode, destination_id, generation, speed,
 			offset, payload, length, transaction_callback, &d);
 	wait_for_completion(&d.done);
+	destroy_timer_on_stack(&t.split_timeout_timer);
 
 	return d.rcode;
 }
-- 
Stefan Richter
-=====-==-=- -=-- ===--
http://arcgraph.de/sr/




