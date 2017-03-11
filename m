Message-ID: <1489253045.1593.2.camel@gmail.com>
Subject: Re: Firewire on ARM
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Date: Sat, 11 Mar 2017 18:24:05 +0100
In-Reply-To: <3f797117-6ca6-5ec8-f4f9-b99efad089b5@gmail.com>
References: <635f261e-3b36-c18f-0cce-f0c58ae4b827@gmail.com>
	<0cdfa3d4-8a24-c58e-ecf3-917624d897f4@ladisch.de>
	<3f797117-6ca6-5ec8-f4f9-b99efad089b5@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I looked more deeply into this.

>  > Do other PCIe cards work?
> 
> That's something I currently don't know. I just purchased a miniPCIe 
> ethernet card to figure out in my board.

An ethernet miniPCIe card works without any problems.

Then, I instrumented ohci.c a lot. What made me curious is that after some time I get no more
interrupts. So I have this (somehow obscure?) theory:

PCIe devices can only make edge triggered interrupts (whether its MSI or legacy INTx handling makes
no difference), otherwise endpoints or bridges have to send these messages continuously until
acknowledge.

In irq_handler we read out 
event = reg_read(ohci, OHCI1394_IntEventClear);

Then the events are handled accordingly. The question is what happens if more events happen while
the first interrupt is served. This question is more related what happens in the silicon: What arms
the interrupt engine in the chip to emit a new MSI? I could be any write OHCI1394_IntEventClear or
that every signaled event was served (meaning that OHCI1394_IntEventSet/OHCI1394_IntEventClear) is
0x00. Unfortunately, I did not find any information about that in the datasheets (FW643 and
XIO2213B).

To get some more insight re-read OHCI1394_IntEventClear just before leaving irq_handler and
printk'ed it. Interestingly, the last interrupt coming in (before no more interrupts are served) had
an event flewed in after the first read of OHCI1394_IntEventClear. All interrupts served before
haven't shown this. So this seem to support my theory.

It seems to me that the IRQ handler was written with level triggered interrupts in mind (quite
normal for standard PCI).

Any comments on this theory? I have to admit that I'm not a decent PCIe expert.

Regards,

Stephan



