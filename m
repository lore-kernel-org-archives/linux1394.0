Date: Sat, 17 Mar 2007 10:28:27 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 05/11 update] ieee1394: ohci1394: tweak lookup tables
In-Reply-To: <tkrat.3257adbfab236692@s5r6.in-berlin.de>
Message-ID: <tkrat.6356e58c5a97e5b1@s5r6.in-berlin.de>
References: <tkrat.a0e98029eed77020@s5r6.in-berlin.de>
	<tkrat.3257adbfab236692@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Reverse the #if(n)def logic around a lookup table.
Add comments to another lookup table.
Save a few bytes text by using char for the tables.
Remove the inline keyword of a function which is called only once.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

Update:
The sign of char depends on compiler, architecture, or compiler switches.
Declare signed char or unsigned char explicitly if used for numerals.

 drivers/ieee1394/ohci1394.c |   37 +++++++++++++++++++++++++-----------
 1 file changed, 26 insertions(+), 11 deletions(-)


Index: linux/drivers/ieee1394/ohci1394.c
===================================================================
--- linux.orig/drivers/ieee1394/ohci1394.c
+++ linux/drivers/ieee1394/ohci1394.c
@@ -179,8 +179,10 @@ static int alloc_dma_trm_ctx(struct ti_o
 
 static void ohci1394_pci_remove(struct pci_dev *pdev);
 
-#ifndef __LITTLE_ENDIAN
-static const size_t hdr_sizes[] = {
+#ifdef __LITTLE_ENDIAN
+#define header_le32_to_cpu(w,x) do {} while (0)
+#else
+static const unsigned char hdr_sizes[] = {
 	3,	/* TCODE_WRITEQ */
 	4,	/* TCODE_WRITEB */
 	3,	/* TCODE_WRITE_RESPONSE */
@@ -207,9 +209,7 @@ static inline void header_le32_to_cpu(qu
 	while (size--)
 		data[size] = le32_to_cpu(data[size]);
 }
-#else
-#define header_le32_to_cpu(w,x) do {} while (0)
-#endif /* !LITTLE_ENDIAN */
+#endif /* __LITTLE_ENDIAN */
 
 /***********************************
  * IEEE-1394 functionality section *
@@ -2563,21 +2563,36 @@ static void insert_dma_buffer(struct dma
 #define cond_le32_to_cpu(data, noswap) \
 	(noswap ? data : le32_to_cpu(data))
 
-static const int TCODE_SIZE[16] = {20, 0, 16, -1, 16, 20, 20, 0,
-			    -1, 0, -1, 0, -1, -1, 16, -1};
+static const signed char tcode_to_size[16] = {
+	20,	/* TCODE_WRITEQ */
+	 0,	/* TCODE_WRITEB */
+	16,	/* TCODE_WRITE_RESPONSE */
+	-1,	/* reserved */
+	16,	/* TCODE_READQ */
+	20,	/* TCODE_READB */
+	20,	/* TCODE_READQ_RESPONSE */
+	 0,	/* TCODE_READB_RESPONSE */
+	-1,	/* TCODE_CYCLE_START */
+	 0,	/* TCODE_LOCK_REQUEST */
+	-1,	/* TCODE_ISO_DATA */
+	 0,	/* TCODE_LOCK_RESPONSE */
+	-1,	/* reserved */
+	-1,	/* reserved */
+	16,	/* link-internal for PHY packet transmit */
+	-1,	/* reserved */
+};
 
 /*
  * Determine the length of a packet in the buffer
  * Optimization suggested by Pascal Drolet <pascal.drolet@informission.ca>
  */
-static inline int packet_length(struct dma_rcv_ctx *d, int idx,
-				quadlet_t *buf_ptr, int offset,
-				unsigned char tcode, int noswap)
+static int packet_length(struct dma_rcv_ctx *d, int idx, quadlet_t *buf_ptr,
+			 int offset, unsigned char tcode, int noswap)
 {
 	int length = -1;
 
 	if (d->type == DMA_CTX_ASYNC_REQ || d->type == DMA_CTX_ASYNC_RESP) {
-		length = TCODE_SIZE[tcode];
+		length = tcode_to_size[tcode];
 		if (length == 0) {
 			if (offset + 12 >= d->buf_size) {
 				length = (cond_le32_to_cpu(d->buf_cpu[(idx + 1) % d->num_desc]


-- 
Stefan Richter
-=====-=-=== --== =---=
http://arcgraph.de/sr/




