Date: Wed, 24 Apr 2013 09:10:32 -0700
From: Andy Leiserson <andy@leiserson.org>
Subject: Re: vt6306 wake bit behavior
Message-ID: <20130424161032.GA18674@leiserson.org>
References: <20130422004835.GK32155@leiserson.org>
	<20130422215117.5d0005df@stein>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="DocE+STaALJfprDB"
Content-Disposition: inline
In-Reply-To: <20130422215117.5d0005df@stein>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--DocE+STaALJfprDB
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline

On Mon, Apr 22, 2013 at 09:51:17PM +0200, Stefan Richter wrote:
>On Apr 21 Andy Leiserson wrote:
>> I've looked into some problems with the wake bit on a vt6306 family
>> chip (1106:3044, rev 46).
>>
>> ...
>
> As far as I know, all VT6306 based cards are configured as OHCI 1.0
> cards.  In contrast, many (but not all) VT6307/6308 cards are shipped
> as 1.1. cards.  There is a tool to set VT630x cards from 1.0 to 1.1 mode
> but it is not known whether that would work on a VT6306 at all.  So as far
> as I know so far, VT6306 only implements OHCI 1.0 which would mean no
> dualbuffer IR support.

I checked in case I was misremembering, but it claims to be a 6306
according to the silkscreen, and it reports itself as OHCI 1.1. It is a
Rosewill branded card that I bought sometime in spring of 2010, so it's
probably a bit newer than many of these cards.

> ...
>
> I suspect this is a packet-per-buffer specific problem of this chip,
> because that would explain why ohci1394 etc. with buffer-fill never
> faulted in this way.

There is one other factor, which is whether the DMA program uses
descriptor blocks with z > 1. If my theory is correct and SW only used
single-descriptor blocks, then the problem wouldn't appear.

> ...
>
> Maybe we should even restrict this quirk to VT6306, i.e. leave the later
> VIA controller models out of this.

I agree that makes sense, here is a new version of the patch that
enables the quirk only for VT630x IDs and revision <= 46. I don't know
whether the 6307/8 have the same issue.

I've also changed the unlikely() to apply only to the quirk test and not
the other conditions for filling in the extra buffer address.

--DocE+STaALJfprDB
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment;
	filename="0001-add-quirk-for-VT6306-wake-bit-behavior-v2.patch"

>>>From fc42a6e92e42d8c42a12e8b5546e7dc487c3b599 Mon Sep 17 00:00:00 2001
From: Andy Leiserson <andy@leiserson.org>
Date: Sun, 21 Apr 2013 17:43:11 -0700
Subject: [PATCH] add quirk for VT6306 wake bit behavior

VT6306 seems to reread the wrong descriptor when the wake bit is
written. work around by putting a copy of the branch address in the
first descriptor of the block.

Signed-off-by: Andy Leiserson <andy@leiserson.org>
---
 drivers/firewire/ohci.c |   36 +++++++++++++++++++++++++++++++++---
 1 file changed, 33 insertions(+), 3 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 0a0225a..b2cf0d6 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -69,6 +69,8 @@
 #define DESCRIPTOR_BRANCH_ALWAYS	(3 << 2)
 #define DESCRIPTOR_WAIT			(3 << 0)
 
+#define DESCRIPTOR_CMD			(0xf << 12)
+
 struct descriptor {
 	__le16 req_count;
 	__le16 control;
@@ -150,10 +152,11 @@ struct context {
 	struct descriptor *last;
 
 	/*
-	 * The last descriptor in the DMA program.  It contains the branch
+	 * The last descriptor block in the DMA program. It contains the branch
 	 * address that must be updated upon appending a new descriptor.
 	 */
 	struct descriptor *prev;
+	int prev_z;
 
 	descriptor_callback_t callback;
 
@@ -268,7 +271,9 @@ static char ohci_driver_name[] = KBUILD_MODNAME;
 #define PCI_DEVICE_ID_TI_TSB12LV22	0x8009
 #define PCI_DEVICE_ID_TI_TSB12LV26	0x8020
 #define PCI_DEVICE_ID_TI_TSB82AA2	0x8025
+#define PCI_DEVICE_ID_VIA_VT630X	0x3044
 #define PCI_VENDOR_ID_PINNACLE_SYSTEMS	0x11bd
+#define PCI_REV_ID_VIA_VT6306		0x46
 
 #define QUIRK_CYCLE_TIMER		1
 #define QUIRK_RESET_PACKET		2
@@ -276,6 +281,7 @@ static char ohci_driver_name[] = KBUILD_MODNAME;
 #define QUIRK_NO_1394A			8
 #define QUIRK_NO_MSI			16
 #define QUIRK_TI_SLLZ059		32
+#define QUIRK_IR_WAKE			64
 
 /* In case of multiple matches in ohci_quirks[], only the first one is used. */
 static const struct {
@@ -317,6 +323,9 @@ static const struct {
 	{PCI_VENDOR_ID_TI, PCI_ANY_ID, PCI_ANY_ID,
 		QUIRK_RESET_PACKET},
 
+	{PCI_VENDOR_ID_VIA, PCI_DEVICE_ID_VIA_VT630X, PCI_REV_ID_VIA_VT6306,
+		QUIRK_CYCLE_TIMER | QUIRK_NO_MSI | QUIRK_IR_WAKE},
+
 	{PCI_VENDOR_ID_VIA, PCI_ANY_ID, PCI_ANY_ID,
 		QUIRK_CYCLE_TIMER | QUIRK_NO_MSI},
 };
@@ -331,6 +340,7 @@ MODULE_PARM_DESC(quirks, "Chip quirks (default = 0"
 	", no 1394a enhancements = "	__stringify(QUIRK_NO_1394A)
 	", disable MSI = "		__stringify(QUIRK_NO_MSI)
 	", TI SLLZ059 erratum = "	__stringify(QUIRK_TI_SLLZ059)
+	", IR wake unreliable = "	__stringify(QUIRK_IR_WAKE)
 	")");
 
 #define OHCI_PARAM_DEBUG_AT_AR		1
@@ -1150,6 +1160,7 @@ static int context_init(struct context *ctx, struct fw_ohci *ohci,
 	ctx->buffer_tail->used += sizeof(*ctx->buffer_tail->buffer);
 	ctx->last = ctx->buffer_tail->buffer;
 	ctx->prev = ctx->buffer_tail->buffer;
+	ctx->prev_z = 1;
 
 	return 0;
 }
@@ -1214,14 +1225,33 @@ static void context_append(struct context *ctx,
 {
 	dma_addr_t d_bus;
 	struct descriptor_buffer *desc = ctx->buffer_tail;
+	struct descriptor *d_branch;
 
 	d_bus = desc->buffer_bus + (d - desc->buffer) * sizeof(*d);
 
 	desc->used += (z + extra) * sizeof(*d);
 
 	wmb(); /* finish init of new descriptors before branch_address update */
-	ctx->prev->branch_address = cpu_to_le32(d_bus | z);
-	ctx->prev = find_branch_descriptor(d, z);
+	
+	d_branch = find_branch_descriptor (ctx->prev, ctx->prev_z);
+	d_branch->branch_address = cpu_to_le32(d_bus | z);
+
+	/* VT6306 incorrectly checks only the single descriptor at the
+	 * CommandPtr when the wake bit is written, so if it's a
+	 * multi-descriptor block starting with an INPUT_MORE, put a copy of
+	 * the branch address in the first descriptor.
+	 *
+	 * Not doing this for transmit contexts since not sure how it interacts
+	 * with skip addresses. */
+	if (unlikely(ctx->ohci->quirks & QUIRK_IR_WAKE) &&
+	    d_branch != ctx->prev &&
+	    (ctx->prev->control & cpu_to_le16(DESCRIPTOR_CMD)) ==
+	     cpu_to_le16(DESCRIPTOR_INPUT_MORE)) {
+		ctx->prev->branch_address = cpu_to_le32(d_bus | z);
+	}
+
+	ctx->prev = d;
+	ctx->prev_z = z;
 }
 
 static void context_stop(struct context *ctx)
-- 
1.7.10.4


--DocE+STaALJfprDB--



