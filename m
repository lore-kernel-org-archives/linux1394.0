Message-ID: <4B263218.8080709@ladisch.de>
Date: Mon, 14 Dec 2009 13:39:52 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH 3/3] firewire: ohci: fix dual-buffer-mode big-header packet
	handling
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

When counting an isochronous packet's data bytes that might have spilled
over into the following descriptors, we have to exclude any data bytes
that were put into the packet header buffer.  Otherwise, when
excess_bytes becomes too big, the driver assumes that not-yet-completed
descriptors contain data from previous completed descriptors and retires
them, and eventually the page containing those descriptors is moved into
the free list although the controller still does DMA on them.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
---
 drivers/firewire/ohci.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- linux-2.6/drivers/firewire/ohci.c
+++ linux-2.6/drivers/firewire/ohci.c
@@ -1813,7 +1813,7 @@ static int handle_ir_dualbuffer_packet(s
 		container_of(context, struct iso_context, context);
 	struct db_descriptor *db = (struct db_descriptor *) d;
 	__le32 *ir_header;
-	size_t header_length;
+	size_t header_length, first_size;
 	void *p, *end;
 
 	if (db->first_res_count != 0 && db->second_res_count != 0) {
@@ -1826,6 +1826,7 @@ static int handle_ir_dualbuffer_packet(s
 
 	header_length = le16_to_cpu(db->first_req_count) -
 		le16_to_cpu(db->first_res_count);
+	first_size = max(ctx->base.header_size, (size_t)8);
 
 	p = db + 1;
 	end = p + header_length;
@@ -1833,7 +1834,8 @@ static int handle_ir_dualbuffer_packet(s
 		copy_iso_headers(ctx, p);
 		ctx->excess_bytes +=
 			(le32_to_cpu(*(__le32 *)(p + 4)) >> 16) & 0xffff;
-		p += max(ctx->base.header_size, (size_t)8);
+		ctx->excess_bytes -= first_size - 8;
+		p += first_size;
 	}
 
 	ctx->excess_bytes -= le16_to_cpu(db->second_req_count) -



