Message-ID: <4C29C1CA.1050705@ladisch.de>
Date: Tue, 29 Jun 2010 11:50:02 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH] firewire: cdev: check write quadlet request length to avoid
	buffer overflow
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richer <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Check that the data length of a write quadlet request actually is large
enough for a quadlet.  Otherwise, fw_fill_request could access the four
bytes after the end of the outbound_transaction_event structure.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
---
 drivers/firewire/core-cdev.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -593,6 +593,9 @@ static int ioctl_send_request(struct cli
 {
 	switch (arg->send_request.tcode) {
 	case TCODE_WRITE_QUADLET_REQUEST:
+		if (arg->send_request.length < 4)
+			return -EINVAL;
+		break;
 	case TCODE_WRITE_BLOCK_REQUEST:
 	case TCODE_READ_QUADLET_REQUEST:
 	case TCODE_READ_BLOCK_REQUEST:
@@ -1293,6 +1296,9 @@ static int ioctl_send_broadcast_request(
 
 	switch (a->tcode) {
 	case TCODE_WRITE_QUADLET_REQUEST:
+		if (a->length < 4)
+			return -EINVAL;
+		break;
 	case TCODE_WRITE_BLOCK_REQUEST:
 		break;
 	default:



