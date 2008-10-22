Date: Wed, 22 Oct 2008 15:59:42 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: [Patch] firewire: don't leak dma memory on module removal
Message-ID: <20081022195942.GA8121@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

 fw-card.c |    2 +-
 fw-ohci.c |   26 ++++++++++++++++++++++++++
 2 files changed, 27 insertions(+), 1 deletion(-)

This has been tested with

while true ; do modprobe firewire_ohci ; sleep 1 ; rmmod \
 firewire_ohci ; date ; grep LowFree /proc/meminfo ; done

which slows a sporadic drop in LowFree instead of the consistant one
we used to see.  There probably are still more leaks here, but I'm not
sure where. . .

---

The transmit and receive context dma memory was not being freed on
module removal.  Neither was the config rom memory.  Fix that.

The ab->next assignment is pure paranoia.

Also included here is a fix for a typo in a comment in fw-card.c It
can safely be split into a separate patch.

Signed-off-by: Jay Fenlason <fenlason@redhat.com>

diff -upr for-next/fw-card.c dma-leak/fw-card.c
--- for-next/fw-card.c	2008-10-07 11:26:15.000000000 -0400
+++ dma-leak/fw-card.c	2008-10-22 14:40:14.000000000 -0400
@@ -76,7 +76,7 @@ generate_config_rom(struct fw_card *card
 	 * controller, block reads to the config rom accesses the host
 	 * memory, but quadlet read access the hardware bus info block
 	 * registers.  That's just crack, but it means we should make
-	 * sure the contents of bus info block in host memory mathces
+	 * sure the contents of bus info block in host memory matches
 	 * the version stored in the OHCI registers.
 	 */
 
diff -upr for-next/fw-ohci.c dma-leak/fw-ohci.c
--- for-next/fw-ohci.c	2008-10-16 11:43:21.000000000 -0400
+++ dma-leak/fw-ohci.c	2008-10-22 14:43:57.000000000 -0400
@@ -476,6 +476,7 @@ static int ar_context_add_page(struct ar
 	if (ab == NULL)
 		return -ENOMEM;
 
+	ab->next = NULL;
 	memset(&ab->descriptor, 0, sizeof(ab->descriptor));
 	ab->descriptor.control        = cpu_to_le16(DESCRIPTOR_INPUT_MORE |
 						    DESCRIPTOR_STATUS |
@@ -496,6 +497,20 @@ static int ar_context_add_page(struct ar
 	return 0;
 }
 
+static void ar_context_release(struct ar_context *ctx) {
+	struct ar_buffer *ab, *ab_next;
+	size_t offset;
+	dma_addr_t ab_bus;
+
+	for ( ab = ctx->current_buffer; ab; ab = ab_next ) {
+		ab_next = ab->next;
+		offset = offsetof(struct ar_buffer, data);
+		ab_bus = le32_to_cpu(ab->descriptor.data_address) - offset;
+		dma_free_coherent(ctx->ohci->card.device, PAGE_SIZE,
+				  ab, ab_bus );
+	}
+}
+
 #if defined(CONFIG_PPC_PMAC) && defined(CONFIG_PPC32)
 #define cond_le32_to_cpu(v) \
 	(ohci->old_uninorth ? (__force __u32)(v) : le32_to_cpu(v))
@@ -2488,8 +2503,19 @@ static void pci_remove(struct pci_dev *d
 
 	software_reset(ohci);
 	free_irq(dev->irq, ohci);
+
+	if (ohci->next_config_rom && ohci->next_config_rom != ohci->config_rom)
+		dma_free_coherent(ohci->card.device, CONFIG_ROM_SIZE,
+				  ohci->next_config_rom, ohci->next_config_rom_bus);
+	if (ohci->config_rom)
+		dma_free_coherent(ohci->card.device, CONFIG_ROM_SIZE,
+				  ohci->config_rom, ohci->config_rom_bus);
 	dma_free_coherent(ohci->card.device, SELF_ID_BUF_SIZE,
 			  ohci->self_id_cpu, ohci->self_id_bus);
+	ar_context_release(&ohci->ar_request_ctx);
+	ar_context_release(&ohci->ar_response_ctx);
+	context_release(&ohci->at_request_ctx);
+	context_release(&ohci->at_response_ctx);
 	kfree(ohci->it_context_list);
 	kfree(ohci->ir_context_list);
 	pci_iounmap(dev, ohci->registers);



