Message-ID: <4D4695FA.6080401@ladisch.de>
Date: Mon, 31 Jan 2011 11:59:06 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH 2/2] firewire: core: avoid allocating channels with a small
	number
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

There are applications that do not allocate channel numbers from
the IRM but just take a number that they hope is free.  One example
is the firedtv driver.

To prevent conflicts with such applications, avoid the first few
dangerous channel numbers and begin allocating channels at 5 (which
is just a small random number).

One alternative would be to allocate channels downwards, beginning at
channel 30.  On the other hand, allocating channels 32..63 first would
break on many devices where the sixth bit is ignored due to firmware
bugs.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
---
 drivers/firewire/core-iso.c |   13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

--- a/drivers/firewire/core-iso.c
+++ b/drivers/firewire/core-iso.c
@@ -235,12 +235,19 @@ static int manage_bandwidth(struct fw_ca
 static int manage_channel(struct fw_card *card, int irm_id, int generation,
 		u32 channels_mask, u64 offset, bool allocate, __be32 data[2])
 {
+	enum { CHANNEL_OFFSET = 5 };
 	__be32 bit, all, old;
-	int channel, ret = -EIO, retry = 5;
+	int i, channel, ret = -EIO, retry = 5;
 
 	old = all = allocate ? cpu_to_be32(~0) : 0;
 
-	for (channel = 0; channel < 32; channel++) {
+	for (i = 0; i < 32; i++) {
+		/*
+		 * Try to avoid the first few channel numbers because those
+		 * might be used by programs that do not bother to ask the IRM.
+		 */
+		channel = (i + CHANNEL_OFFSET) & 31;
+
 		if (!(channels_mask & 1 << channel))
 			continue;
 
@@ -273,7 +280,7 @@ static int manage_channel(struct fw_card
 		default:
 			if (retry) {
 				retry--;
-				channel--;
+				i--;
 			} else {
 				ret = -EIO;
 			}



