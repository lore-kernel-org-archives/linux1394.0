Message-ID: <4C6909D8.2060904@ladisch.de>
Date: Mon, 16 Aug 2010 11:50:16 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH] firewire: ohci: fix logging of received PHY packets
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

The packet formats used for sent and received PHY packets are different;
ensure that the latter are also handled correctly.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
---
 drivers/firewire/ohci.c |   12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -415,7 +415,7 @@ static void log_ar_at_event(char dir, in
 		return;
 	}
 
-	if (header[0] == ~header[1]) {
+	if (dir == 'T' && header[0] == ~header[1]) {
 		fw_notify("A%c %s, %s, %08x\n",
 		    dir, evts[evt], phys[header[0] >> 30 & 0x3], header[0]);
 		return;
@@ -435,7 +435,15 @@ static void log_ar_at_event(char dir, in
 	}
 
 	switch (tcode) {
-	case 0xe: case 0xa:
+	case 0xe:
+		if (dir == 'R') {
+			fw_notify("A%c %s, %s, %08x\n",
+				  dir, evts[evt], phys[header[1] >> 30 & 0x3],
+				  header[1]);
+			break;
+		}
+		/* fall through */
+	case 0xa:
 		fw_notify("A%c %s, %s\n", dir, evts[evt], tcodes[tcode]);
 		break;
 	case 0x0: case 0x1: case 0x4: case 0x5: case 0x9:



