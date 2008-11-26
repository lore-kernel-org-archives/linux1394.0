Message-ID: <492DC0E7.2000007@s5r6.in-berlin.de>
Date: Wed, 26 Nov 2008 22:34:31 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 1394 util to tell you connection speed (400 v. 800)?
References: <4929FB1A.1010604@tlinx.org> <492A5957.9090107@s5r6.in-berlin.de>
	<492C8DF1.3090300@tlinx.org> <492CA70F.7090405@s5r6.in-berlin.de>
	<492CA83C.4070603@s5r6.in-berlin.de>
	<492DBC6B.7020908@s5r6.in-berlin.de>
In-Reply-To: <492DBC6B.7020908@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linda Walsh <lkml@tlinx.org>
Cc: linux1394-devel@lists.sourceforge.net

> TSB82AA2 controller on a PCIe card (with XIO2000 bridge)

PS:
32 bit PCI cards, especially when used on PCI based boards (in contrast
to PCIe based boards) may be noticeably slower than PCIe cards.  Ditto
CardBus cards (in contrast to ExpressCard cards).

However, I just measured with a TSB82AA2 based CardBus card behind ICH7
southbridge and Ricoh CardBus bridge in the very same PC and it gave
basically the same results as the PCIe card.

I don't have access to a native PCIe controller; TSB82AA2 is a 33 MHz 64
bit PCI chip; XIO2000 and CardBus are 32 bit PCI.

PPS:
Furthermore, some onboard FireWire 800 controllers have been found to
work surprisingly slow in published tests done with other OSs.  Such
boards probably have a flawed DMA implementation.
-- 
Stefan Richter
-=====-==--- =-== ==-=-
http://arcgraph.de/sr/



