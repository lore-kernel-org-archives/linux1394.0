Date: Tue, 28 Aug 2007 19:26:28 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Firewire lockup on 2.6.22.3 in SMP but not UP, old drivers
In-Reply-To: <200708281615.l7SGFhLw027414@cichlid.com>
Message-ID: <tkrat.64c99fc432d97e4f@s5r6.in-berlin.de>
References: <200708281615.l7SGFhLw027414@cichlid.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Burgess <aab@cichlid.com>
Cc: linux1394-devel@lists.sourceforge.net

Andrew Burgess wrote:
>>Andrew Burgess wrote:
>>> I got my flashlight and looked and mine is a 6307 that reports
>>> as rev 80 yet the juju driver misidentifies it as OHCI 1.0

The driver takes this from a register from the chip.

>>05:04.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host
>>Controller (rev 80)
> 
>>Aug 27 20:03:56 stein firewire_ohci: Added fw-ohci device 0000:05:04.0,
>>OHCI version 1.10
> 
> Well that's odd. What drivers? I'm using 2.6.22.5

At the moment 2.6.23-rc2 plus patches to match linux1394-2.6.git master.
But they should give exactly the same results in this matter like those
in 2.6.22.5.  BTW, according to the datasheet which Matthias dug out,
the "0603CD" printed in the 2nd line on my chip means YYWWVV = year/
week/ chip version:  Year 2006, week 03, version CD.

http://www.via.com.tw/en/products/peripherals/1394/vt6307ls/ + VT6307's
+ VT6306's datasheets mention "Dual Buffer mode enhancements".
http://www.via.com.tw/en/products/peripherals/1394/vt6306l/ has no such
wording, and VT6306's + VT6307's datasheets do not contain reference to
the IR DMA ContextControl.dualBufferMode flag.

Both datasheets have the following to say about the Version register:
  Version - OHCI 1.0 Mode ..............reads 0001 0000
  Version - OHCI 1.1 Mode ..............reads 0001 0010
Who knows.  Perhaps there is a random number generator built in which
toggles Version's 2^1 bit.


What happens if you apply the following (wrong and dangerous) change?

--- linux.orig/drivers/firewire/fw-ohci.c
+++ linux/drivers/firewire/fw-ohci.c
@@ -1461,11 +1461,6 @@ ohci_allocate_iso_context(struct fw_card
 		callback = handle_ir_dualbuffer_packet;
 	}
 
-	/* FIXME: We need a fallback for pre 1.1 OHCI. */
-	if (callback == handle_ir_dualbuffer_packet &&
-	    ohci->version < OHCI_VERSION_1_1)
-		return ERR_PTR(-EINVAL);
-
 	spin_lock_irqsave(&ohci->lock, flags);
 	index = ffs(*mask) - 1;
 	if (index >= 0)
@@ -1778,12 +1773,9 @@ ohci_queue_iso(struct fw_iso_context *ba
 
 	if (base->type == FW_ISO_CONTEXT_TRANSMIT)
 		return ohci_queue_iso_transmit(base, packet, buffer, payload);
-	else if (ctx->context.ohci->version >= OHCI_VERSION_1_1)
+	else
 		return ohci_queue_iso_receive_dualbuffer(base, packet,
 							 buffer, payload);
-	else
-		/* FIXME: Implement fallback for OHCI 1.0 controllers. */
-		return -EINVAL;
 }
 
 static const struct fw_card_driver ohci_driver = {

-- 
Stefan Richter
-=====-=-=== =--- ===--
http://arcgraph.de/sr/




