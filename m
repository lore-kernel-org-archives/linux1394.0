Date: Fri, 26 Jan 2007 01:03:01 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] firewire: compress gap_count_table
In-Reply-To: <tkrat.4a00ce60f3601924@s5r6.in-berlin.de>
Message-ID: <tkrat.83108eddedbc97bd@s5r6.in-berlin.de>
References: <tkrat.4a00ce60f3601924@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Compress the table from 17 int to 16 char.
Also remove hard-wired references to the array size.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Index: linux-2.6.20-rc5/drivers/firewire/fw-card.c
===================================================================
--- linux-2.6.20-rc5.orig/drivers/firewire/fw-card.c
+++ linux-2.6.20-rc5/drivers/firewire/fw-card.c
@@ -186,8 +186,8 @@ fw_core_remove_descriptor (struct fw_des
 }
 EXPORT_SYMBOL(fw_core_remove_descriptor);
 
-static const int gap_count_table[17] = {
-	63, 5, 7, 8, 10, 13, 16, 18, 21, 24, 26, 29, 32, 35, 37, 40, 43
+static const char gap_count_table[] = {
+	63, 5, 7, 8, 10, 13, 16, 18, 21, 24, 26, 29, 32, 35, 37, 40
 };
 
 struct bm_data {
@@ -321,10 +321,10 @@ fw_card_bm_work(struct work_struct *work
 
  pick_me:
 	/* Now figure out what gap count to set. */
-	if (card->root_node->max_hops > 16)
-		gap_count = 63;
-	else
+	if (card->root_node->max_hops < ARRAY_SIZE(gap_count_table))
 		gap_count = gap_count_table[card->root_node->max_hops];
+	else
+		gap_count = 63;
 	if (card->gap_count == gap_count)
 		gap_count = -1;
 

-- 
Stefan Richter
-=====-=-=== ---= ==-=-
http://arcgraph.de/sr/




