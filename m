From: Forest Crossman <cyrozap@gmail.com>
Subject: [PATCH] firewire: ohci: Fix misc. spelling/whitespace issues
Date: Sat, 26 Oct 2019 03:20:28 -0500
Message-Id: <20191026082029.10358-1-cyrozap@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de

These are just some inconsequential spelling and whitespace issues I
found while studying the driver.

Signed-off-by: Forest Crossman <cyrozap@gmail.com>
---
 drivers/firewire/ohci.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 522f3addb5bd..50d49dc09d69 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -448,7 +448,7 @@ static const char *evts[] = {
 	[0x0c] = "-reserved-",		[0x0d] = "-reserved-",
 	[0x0e] = "evt_unknown",		[0x0f] = "evt_flushed",
 	[0x10] = "-reserved-",		[0x11] = "ack_complete",
-	[0x12] = "ack_pending ",	[0x13] = "-reserved-",
+	[0x12] = "ack_pending",		[0x13] = "-reserved-",
 	[0x14] = "ack_busy_X",		[0x15] = "ack_busy_A",
 	[0x16] = "ack_busy_B",		[0x17] = "-reserved-",
 	[0x18] = "-reserved-",		[0x19] = "-reserved-",
@@ -1281,7 +1281,7 @@ struct driver_data {
 };
 
 /*
- * This function apppends a packet to the DMA queue for transmission.
+ * This function appends a packet to the DMA queue for transmission.
  * Must always be called with the ochi->lock held to ensure proper
  * generation handling and locking around packet queue manipulation.
  */
-- 
2.20.1




