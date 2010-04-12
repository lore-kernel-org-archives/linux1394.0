Message-ID: <4BC2DA7B.20607@ladisch.de>
Date: Mon, 12 Apr 2010 10:31:55 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 4/4] firewire: ohci: fix up configuration of TI chips
References: <4BB4B12F.80600@ladisch.de> <4BC064A5.7080009@s5r6.in-berlin.de>
In-Reply-To: <4BC064A5.7080009@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Clemens Ladisch wrote:
> > +	/* TI OHCI-Lynx and compatible: set recommended configuration bits. */
> > +	if (dev->vendor == PCI_VENDOR_ID_TI) {
> > +		pci_read_config_dword(dev, PCI_CFG_TI_LinkEnh, &link_enh);
> > +
> > +		/* adjust latency of ATx FIFO: use 1.7 KB threshold */
> > +		link_enh &= ~TI_LinkEnh_atx_thresh_mask;
> > +		link_enh |= TI_LinkEnh_atx_thresh_1_7K;
> [...]
> 
> 1.  I hope TSB12LV22 ignores if we set any reserved bits of the link
> enhancements register to 1.

Any reserved bits that can (but must not) be set are documented.

> 2.  I wonder why the sentence "For most applications the 1.7K-byte
> threshold is optimal." was removed from the TSB82AA2 manual but is there
> again in the XIO2213A manual.  Maybe store-and-forward is a better
> choice in case of S800 transmission and a single-PCI bus mainboard with
> which PCI contention is high.

Or the writer noticed that the default changed from 1.7 KB to 4 KB and
did not know why.  (This default is actually configured by the EEPROM
and so depends on what the card manufacturer smoked on that day.)

> I could attempt to test [...]
> Of course I'm too lazy for this and will simply commit your patch.

:)


Regards,
Clemens



