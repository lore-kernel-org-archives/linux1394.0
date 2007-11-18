Date: Sun, 18 Nov 2007 05:06:33 -0800 (PST)
From: Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [GIT PULL] FireWire update
In-Reply-To: <1195367645.473fdcdd401ec@webmail.in-berlin.de>
Message-ID: <alpine.LFD.0.9999.0711180504210.3058@woody.linux-foundation.org>
References: <tkrat.9427ebfc20439622@s5r6.in-berlin.de>
	<alpine.LFD.0.9999.0711162004200.4260@woody.linux-foundation.org>
	<1195367645.473fdcdd401ec@webmail.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net



On Sun, 18 Nov 2007, Stefan Richter wrote:

> Linus Torvalds wrote on 2007-11-16:
> >
> > 	irq 19: nobody cared (try booting with the "irqpoll" option)
> > 	[<ffffffff88214b9c>] (irq_handler+0x0/0x1c1 [firewire_ohci])
> ...
> 
> Does it make a difference if you build ieee1394 + ohci1394 instead of
> firewire-core and firewire-ohci?
> 
> (I am answering from an airport, will take a while before I will be able to
> follow up on this.)

I'm leaving for an airport myself in about half an hour, and won't have 
time to try to debug this until when I get back after the thanksgiving 
weekend, but it seems like this actually is a fairly rare occurrence. In 
fact, I think I only made it happen with the Fedora kernel I had installed 
initially, and haven't seen it since I recompiled my own.

So I think you can ignore it, if I see it again I'll try to figure out 
if I can tell what triggers it.

			Linus



