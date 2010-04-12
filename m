Message-ID: <4BC2DB52.8030709@ladisch.de>
Date: Mon, 12 Apr 2010 10:35:30 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH 3/4] firewire: ohci: prevent aliasing of locally handled
	register addresses
References: <4BB4B12F.80600@ladisch.de> <4BC064A5.7080009@s5r6.in-berlin.de>
	<tkrat.737a212fca8195c5@s5r6.in-berlin.de>
	<4BC2DA80.8050406@ladisch.de>
In-Reply-To: <4BC2DA80.8050406@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

We must compute the offset from the CSR register base with the
full 48 address bits to prevent matching with addresses whose
lower 32 bits happen to be equal with one of the specially
handled registers.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>

--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -1243,8 +1243,7 @@ static void handle_local_lock(struct fw_
 
 static void handle_local_request(struct context *ctx, struct fw_packet *packet)
 {
-	u64 offset;
-	u32 csr;
+	u64 offset, csr;
 
 	if (ctx == &ctx->ohci->at_request_ctx) {
 		packet->ack = ACK_PENDING;



