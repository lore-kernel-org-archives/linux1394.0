Message-ID: <4BC570CE.90008@ladisch.de>
Date: Wed, 14 Apr 2010 09:37:50 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH] firewire: core: add more symbols for node capability bits
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Instead of using a magic number, use symbols for the bits in the node
capabilities key.  Also add comments for these and the bus information
block bits, and rename IMC to its actual name, IRMC.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>

--- alsa.orig/alsa-kernel/drivers/firewire/core-card.c
+++ alsa/alsa-kernel/drivers/firewire/core-card.c
@@ -69,11 +69,31 @@ static size_t config_rom_length = 1 + 4 
 #define BIB_MAX_ROM(v)		((v) <<  8)
 #define BIB_MAX_RECEIVE(v)	((v) << 12)
 #define BIB_CYC_CLK_ACC(v)	((v) << 16)
-#define BIB_PMC			((1) << 27)
-#define BIB_BMC			((1) << 28)
-#define BIB_ISC			((1) << 29)
-#define BIB_CMC			((1) << 30)
-#define BIB_IMC			((1) << 31)
+#define BIB_ADJ			((1) << 26) /* adjustable (IEEE 1394.1) */
+#define BIB_PMC			((1) << 27) /* power manager capable */
+#define BIB_BMC			((1) << 28) /* bus manager capable */
+#define BIB_ISC			((1) << 29) /* iso transfer capable */
+#define BIB_CMC			((1) << 30) /* cycle master capable */
+#define BIB_IRMC		((1) << 31) /* iso resource manager capable */
+
+/* implemented bits in the CSR STATUS_CLEAR/SET registers */
+#define NODE_CAP_INIT		(1 <<  0) /* state=initializing */
+#define NODE_CAP_DED		(1 <<  1) /* state=dead */
+#define NODE_CAP_OFF		(1 <<  2) /* off */
+#define NODE_CAP_ATN		(1 <<  3) /* atn */
+#define NODE_CAP_ELO		(1 <<  4) /* elog */
+#define NODE_CAP_DRQ		(1 <<  6) /* dreq */
+#define NODE_CAP_LST		(1 <<  7) /* lost */
+/* addressing */
+#define NODE_CAP_FIX		(1 <<  8) /* fixed addressing mode */
+#define NODE_CAP_64		(1 <<  9) /* 64-bit addressing mode */
+#define NODE_CAP_PRV		(1 << 10) /* has private space FFFFExxxxxxx */
+/* implemented CSR registers */
+#define NODE_CAP_BAS		(1 << 11) /* TEST_START/STATUS */
+#define NODE_CAP_EXT		(1 << 12) /* ARGUMENT */
+#define NODE_CAP_INT		(1 << 13) /* INTERRUPT_TARGET/MASK */
+#define NODE_CAP_MS		(1 << 14) /* MESSAGE_REQUEST/RESPONSE */
+#define NODE_CAP_SPT		(1 << 15) /* SPLIT_TIMEOUT */
 
 static void generate_config_rom(struct fw_card *card, __be32 *config_rom)
 {
@@ -97,12 +117,16 @@ static void generate_config_rom(struct f
 		BIB_GENERATION(card->config_rom_generation++ % 14 + 2) |
 		BIB_MAX_ROM(2) |
 		BIB_MAX_RECEIVE(card->max_receive) |
-		BIB_BMC | BIB_ISC | BIB_CMC | BIB_IMC);
+		BIB_BMC | BIB_ISC | BIB_CMC | BIB_IRMC);
 	config_rom[3] = cpu_to_be32(card->guid >> 32);
 	config_rom[4] = cpu_to_be32(card->guid);
 
 	/* Generate root directory. */
-	config_rom[6] = cpu_to_be32(0x0c0083c0); /* node capabilities */
+	config_rom[6] = cpu_to_be32(
+		(CSR_NODE_CAPABILITIES << 24) |
+		NODE_CAP_DRQ | NODE_CAP_LST |
+		NODE_CAP_FIX | NODE_CAP_64 |
+		NODE_CAP_SPT);
 	i = 7;
 	j = 7 + descriptor_count;
 



