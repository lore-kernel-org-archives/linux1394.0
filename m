From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH 3/3] firewire: core: Start delayed bm_work immediately if
	rescheduled
Date: Tue, 18 Feb 2014 08:19:46 -0500
Message-Id: <1392729586-5021-4-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <1392729586-5021-1-git-send-email-peter@hurleysoftware.com>
References: <1392729586-5021-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>

If bm_work has already been scheduled with a timed delay,
rescheduling with a delay of 0 has no effect; specifically it
does not move up the scheduled work to execute immediately.

When delay = 0, (re)schedule bm_work immediately with mod_delayed_work().

Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/firewire/core-card.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/firewire/core-card.c b/drivers/firewire/core-card.c
index 9347d40..e71d4a6 100644
--- a/drivers/firewire/core-card.c
+++ b/drivers/firewire/core-card.c
@@ -293,7 +293,10 @@ static const char gap_count_table[] = {
 void fw_schedule_bm_work(struct fw_card *card, unsigned long delay)
 {
 	fw_card_get(card);
-	if (!schedule_delayed_work(&card->bm_work, delay))
+	if (!delay) {
+		if (mod_delayed_work(system_wq, &card->bm_work, 0))
+			fw_card_put(card);
+	} else if (!schedule_delayed_work(&card->bm_work, delay))
 		fw_card_put(card);
 }
 
-- 
1.8.1.2




