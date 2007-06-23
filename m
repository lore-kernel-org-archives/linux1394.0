Date: Sat, 23 Jun 2007 20:28:17 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [RFT PATCH] firewire: descriptor.data_address is little endian
In-Reply-To: <20070623174746.GA18829@suse.de>
Message-ID: <tkrat.3b45d6be963f1c94@s5r6.in-berlin.de>
References: <11805663954198-git-send-email-krh@redhat.com>
	<20070623174746.GA18829@suse.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On 23 Jun, Olaf Hering wrote:
> With 2aef469a35a273609beaa7094d5a07c1f6d75285 reverted, the sbp2 disks
> are discovered again on my PowerMac G5 Dual Core.
...
> With plain Linus tree, I run into
> giving up on config rom for node id %x

How about the following?  It's poking in the dark, but...


From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: firewire: descriptor.data_address is little endian

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/fw-ohci.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

Index: linux/drivers/firewire/fw-ohci.c
===================================================================
--- linux.orig/drivers/firewire/fw-ohci.c
+++ linux/drivers/firewire/fw-ohci.c
@@ -373,8 +373,8 @@ static void ar_context_tasklet(unsigned 
 
 		offset = offsetof(struct ar_buffer, data);
 		dma_unmap_single(ohci->card.device,
-				 ab->descriptor.data_address - offset,
-				 PAGE_SIZE, DMA_BIDIRECTIONAL);
+			le32_to_cpu(ab->descriptor.data_address) - offset,
+			PAGE_SIZE, DMA_BIDIRECTIONAL);
 
 		buffer = ab;
 		ab = ab->next;
@@ -427,7 +427,7 @@ static void ar_context_run(struct ar_con
 	size_t offset;
 
 	offset = offsetof(struct ar_buffer, data);
-	ab_bus = ab->descriptor.data_address - offset;
+	ab_bus = le32_to_cpu(ab->descriptor.data_address) - offset;
 
 	reg_write(ctx->ohci, COMMAND_PTR(ctx->regs), ab_bus | 1);
 	reg_write(ctx->ohci, CONTROL_SET(ctx->regs), CONTEXT_RUN);

-- 
Stefan Richter
-=====-=-=== -==- =-===
http://arcgraph.de/sr/




