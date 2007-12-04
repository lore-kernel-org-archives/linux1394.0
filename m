Message-ID: <4754E4E8.4050408@redhat.com>
Date: Tue, 04 Dec 2007 00:26:00 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Iso Receive support (juju), v3
References: <47544E40.6060004@redhat.com> <4754741F.50505@s5r6.in-berlin.de>
	<47548A38.8080002@redhat.com> <475497DE.5040804@s5r6.in-berlin.de>
In-Reply-To: <475497DE.5040804@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Jarod Wilson wrote:
>> Stefan Richter wrote:
>>> Dvgrab still stops capturing after 1 frame with my VIA VT6306(?) rev.46
>>> based CardBus card in all tests, but I did only a few tests with that
>>> card.
> 
> I've also got an onboard VT6306 and another one on a PCI card in an
> uniprocessor PC.  I should update and test this dust catcher some day.
> 
>> I'm going to wager that whatever it is, its probably the same thing
>> hitting me with my OHCI 1.0 VT6307 systems.
> 
> FWIW, this VT6306 CardBus card does not generate interrupts anymore
> after the first one or two frames came in.  I should thumb through the
> spec once more to get a better picture of the issue.

Sounds pretty much like what I was seeing. When descriptors/packets are 
initially queued up, we usually wind up with 3 queued with the IRQ bit 
set. Typically, right around the time we handle the first IRQ, more 
packets (including another IRQ one) get queued up. In my case, 
additional packets never got queued up until *after* all 3 of the 
original IRQ's had been processed. Since the context program already 
made it to an INPUT_LAST descriptor with a Z value of 0, it thinks that 
everything is done, doesn't wake up and start handling the additional 
packets we've queued up, and never fires on another IRQ. :\

> I hope it's not a show-stopping erratum of the chips.

Likewise. Of possible interest is the fact that I actually *could* get 
video off my 6307's w/the first cut of ohci 1.0 support... I'd hate to 
think the committed code was *too* efficient for these chipsets, but... :)

-- 
Jarod Wilson
jwilson@redhat.com



