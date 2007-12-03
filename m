Message-ID: <4754741F.50505@s5r6.in-berlin.de>
Date: Mon, 03 Dec 2007 22:24:47 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Iso Receive support (juju), v3
References: <47544E40.6060004@redhat.com>
In-Reply-To: <47544E40.6060004@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> Third rendition of FireWire OHCI 1.0 Isochronous Receive support,
...
> Successfully tested in OHCI 1.1 mode on the following chipsets:
> 
> - NEC uPD72847 (rev 01), OHCI 1.1 (PCI)
> - Ti XIO2200(A) (rev 01), OHCI 1.1 (PCIe)
> - Ti TSB41AB2 (rev 01), OHCI 1.1 (PCI on SB Audigy)
> - Apple UniNorth 2 (rev 81), OHCI 1.1 (PowerBook G4 onboard)

  - TI TSB82AA2, OHCI 1.1 (behind XIO2000 PCIe bridge)
  - VIA VT6307, OHCI 1.1 (PCI, MSI motherboard)

> Successfully tested in OHCI 1.0 mode on the following chipsets:
> 
> - Agere FW323 (rev 06), OHCI 1.0 (Mac Mini onboard)
> - Agere FW323 (rev 06), OHCI 1.0 (PCI)
> - Via VT6306 (rev 46), OHCI 1.0 (PCI)
> - NEC OrangeLink (rev 01), OHCI 1.0 (PCI)
> - NEC uPD72847 (rev 01), OHCI 1.1 (PCI)
> - Ti XIO2200(A) (rev 01), OHCI 1.1 (PCIe)

  - NEC OrangeLink, OHCI 1.0 (CardBus)

Dvgrab still stops capturing after 1 frame with my VIA VT6306(?) rev.46
based CardBus card in all tests, but I did only a few tests with that card.

Patch has been committed to linux1394-2.6.git.  Will probably forward it
to Linus by the end of the week.

Thanks a lot.
-- 
Stefan Richter
-=====-=-=== ==-- ---==
http://arcgraph.de/sr/



