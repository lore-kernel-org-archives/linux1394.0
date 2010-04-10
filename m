Message-ID: <4BC064A5.7080009@s5r6.in-berlin.de>
Date: Sat, 10 Apr 2010 13:44:37 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 4/4] firewire: ohci: fix up configuration of TI chips
References: <4BB4B12F.80600@ladisch.de>
In-Reply-To: <4BB4B12F.80600@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> +	/* TI OHCI-Lynx and compatible: set recommended configuration bits. */
> +	if (dev->vendor == PCI_VENDOR_ID_TI) {
> +		pci_read_config_dword(dev, PCI_CFG_TI_LinkEnh, &link_enh);
> +
> +		/* adjust latency of ATx FIFO: use 1.7 KB threshold */
> +		link_enh &= ~TI_LinkEnh_atx_thresh_mask;
> +		link_enh |= TI_LinkEnh_atx_thresh_1_7K;
[...]

Let's see,

  - the TSB12LV22 (PCI 1394-1995 + p1394a OHCI 1.0 link) manual does not
    mention the atx_thresh register field.

  - The TSB12LV26 (PCI 1394a OHCI 1.0 link),
    TSB43AB21A (PCI 1394a OHCI 1.1 link and phy),
    TSB43AB22A (PCI 1394a OHCI 1.1 link and phy),
    TSB43AB23 (PCI 1394a OHCI 1.1 link and phy) manuals say:

	00 = Threshold ~2kB = store-and-forward operation
	01 = Threshold ~1.7kB (default, optimal for most applications)
	02 = Threshold ~1kB
	03 = Threshold 0.5kB

  - The TSB82AA2 (PCI 1394b OHCI 1.2-draft link) manual says:

	00 = Threshold ~4kB = store-and-forward operation (default)
	01 = Threshold ~1.7kB
	02 = Threshold ~1kB
	03 = Threshold 0.5kB

  - XIO2213A (PCIe bridge + PCI 1394b OHCI 1.2-draft link and phy)
    manual says:

	00 = Threshold ~4kB = store-and-forward operation (default)
	01 = Threshold ~1.7kB (optimal for most applications)
	02 = Threshold ~1kB
	03 = Threshold 0.5kB

[01...03 means that the link begins to transmit large packets at the
respective threshold even if the rest of the packet was not yet read
from RAM into the AT FIFO.  FIFO underruns may occur, then the receiver
will see a packet error and the sending TI link will re-send the packet
in 00 store-and-forward operation, according to the datasheet.]

So there are two anomalies:

1.  I hope TSB12LV22 ignores if we set any reserved bits of the link
enhancements register to 1.

2.  I wonder why the sentence "For most applications the 1.7K-byte
threshold is optimal." was removed from the TSB82AA2 manual but is there
again in the XIO2213A manual.  Maybe store-and-forward is a better
choice in case of S800 transmission and a single-PCI bus mainboard with
which PCI contention is high.

I could attempt to test TSB82AA2 with my XIO2000 + TSB82AA2 based PCIe
card but I guess it will not behave any different from a XIO2213A.
Furthermore I could go buy a TSB82AA2 CardBus card and test that with an
AMD southbridge PCIe--PCI bridge plus Ricoh PCI-CardBus bridge here, but
then I would probably have to generate more load on that PCI bus, i.e.
put something capable for high I/O load into the other PCI slot...  Of
course I'm too lazy for this and will simply commit your patch.
-- 
Stefan Richter
-=====-==-=- -=-- -=-=-
http://arcgraph.de/sr/



