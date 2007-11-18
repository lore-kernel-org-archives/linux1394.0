Message-ID: <1195367645.473fdcdd401ec@webmail.in-berlin.de>
Date: Sun, 18 Nov 2007 07:34:05 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [GIT PULL] FireWire update
References: <tkrat.9427ebfc20439622@s5r6.in-berlin.de>
	<alpine.LFD.0.9999.0711162004200.4260@woody.linux-foundation.org>
In-Reply-To: <alpine.LFD.0.9999.0711162004200.4260@woody.linux-foundation.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux1394-devel@lists.sourceforge.net

Linus Torvalds wrote on 2007-11-16:
> Does anybody have any ideas about this one?
>
> It's on my new HP laptop, with a Ricoh fw chip (the same chip also does
> cardbus,SD/SDIO/MMC and some other unknown thing):
>
> 	02:06.1 FireWire (IEEE 1394): Ricoh Co Ltd R5C832 IEEE 1394 Controller (rev
> 04) (prog-if 10 [OHCI])
...
> and it doesn't work at all, because it causes this at boot (and resume):
>
> 	irq 19: nobody cared (try booting with the "irqpoll" option)
...
> 	handlers:
> 	[<ffffffff88214b9c>] (irq_handler+0x0/0x1c1 [firewire_ohci])
> 	Disabling IRQ #19
...

Does it make a difference if you build ieee1394 + ohci1394 instead of
firewire-core and firewire-ohci?

(I am answering from an airport, will take a while before I will be able to
follow up on this.)
-- 
Stefan Richter
http://arcgraph.de/sr/



