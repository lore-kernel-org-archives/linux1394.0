Message-ID: <4B263214.7060801@ladisch.de>
Date: Mon, 14 Dec 2009 13:39:48 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH 2/3] firewire: ohci: fix dual-buffer-mode small sync IR packet
	queueing
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

When creating the first descriptor for a sync packet,
ohci_queue_iso_receive_dualbuffer() tries to create a minimum-sized
second buffer.  However, there are no alignment restrictions on the
second buffer, so the minimum size is 1, not 4.

Furthermore, if p->payload_length happens to be smaller than 4, the
rest variable would underflow at the end of the loop body and indicate
a payload size of 4 GB.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
---
 drivers/firewire/ohci.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- linux-2.6/drivers/firewire/ohci.c
+++ linux-2.6/drivers/firewire/ohci.c
@@ -2204,7 +2204,7 @@ static int ohci_queue_iso_receive_dualbu
 
 		if (rest > 0) {
 			if (p->skip && rest == p->payload_length)
-				length = 4;
+				length = 1;
 			else if (offset + rest < PAGE_SIZE)
 				length = rest;
 			else



