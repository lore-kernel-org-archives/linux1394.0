From: Maxim Levitsky <maximlevitsky@gmail.com>
Subject: [PATCH 2/3] firewire: ohci: workaround TI chips not honoring
	res_count on ar context start.
Date: Sun, 14 Nov 2010 01:55:53 +0200
Message-Id: <1289692554-16679-3-git-send-email-maximlevitsky@gmail.com>
In-Reply-To: <1289692554-16679-1-git-send-email-maximlevitsky@gmail.com>
References: <1289692554-16679-1-git-send-email-maximlevitsky@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

They just set it to req_count, and thus break read pointer assumptions.

Signed-off-by: Maxim Levitsky <maximlevitsky@gmail.com>
---
 drivers/firewire/ohci.c |    6 +++++-
 1 files changed, 5 insertions(+), 1 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 4716d45..ebf3fda 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -902,8 +902,12 @@ static int ar_context_init(struct ar_context *ctx,
 static void ar_context_run(struct ar_context *ctx)
 {
 	struct ar_buffer *ab = ctx->current_buffer;
+	size_t offset = offsetof(struct ar_buffer, data);
 
-	ctx->read_pointer = ab->data;
+	/* Some controllers reinitialize the res_count to req_count,
+	so to workaround, always set it here, and reset read pointer */
+	ab->descriptor.res_count  = cpu_to_le16(PAGE_SIZE - offset);
+	ctx->read_pointer = ctx->current_buffer->data;
 
 	reg_write(ctx->ohci, COMMAND_PTR(ctx->regs), ab->bus_address | 1);
 	reg_write(ctx->ohci, CONTROL_SET(ctx->regs), CONTEXT_RUN);
-- 
1.7.1




