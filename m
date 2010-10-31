Date: Sun, 31 Oct 2010 11:29:15 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] firewire: net: rate-limit log spam at transmit failure
Message-ID: <tkrat.01ca17fba0508ae0@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Log messages such as "firewire_net: fwnet_write_complete: failed: 10"
(or "...failed: 11", "...12") only every 20 seconds rather than many
times per second in bad cases.

To do: Improve firewire-net's transmit scheme to reduce or avoid these
failures in the first place.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/net.c |    7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

Index: b/drivers/firewire/net.c
===================================================================
--- a/drivers/firewire/net.c
+++ b/drivers/firewire/net.c
@@ -974,13 +974,12 @@ static void fwnet_transmit_packet_done(s
 static void fwnet_write_complete(struct fw_card *card, int rcode,
 				 void *payload, size_t length, void *data)
 {
-	struct fwnet_packet_task *ptask;
-
-	ptask = data;
+	struct fwnet_packet_task *ptask = data;
+	static unsigned long j;
 
 	if (rcode == RCODE_COMPLETE)
 		fwnet_transmit_packet_done(ptask);
-	else
+	else if (printk_timed_ratelimit(&j, 20 * 1000))
 		fw_error("fwnet_write_complete: failed: %x\n", rcode);
 		/* ??? error recovery */
 }

-- 
Stefan Richter
-=====-==-=- =-=- =====
http://arcgraph.de/sr/




