Message-ID: <4CDCEA10.8000608@s5r6.in-berlin.de>
Date: Fri, 12 Nov 2010 08:17:36 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: net: rate-limit log spam at transmit failure
References: <tkrat.01ca17fba0508ae0@s5r6.in-berlin.de>	
	<tkrat.1b9925fa1d199c23@s5r6.in-berlin.de>
	<4CD7BC78.1040601@ladisch.de>
	<1289537394.15161.20.camel@maxim-laptop>
In-Reply-To: <1289537394.15161.20.camel@maxim-laptop>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Maxim Levitsky <maximlevitsky@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Maxim Levitsky wrote:
> With help of Stefan Richter's patches, firewire networking really works
> fine here, except one thing that is likely won't be able to fix alone.

(One small update is still to be done to these patches.  Expect it soon.)

> The problem is that under specific circumstances, the ohci controller in
> my notebook completely dies.
[...]
> Symptoms after the freeze:
> 
> 1. Nothing can be transmitted/received.
> 
> 2. All packets sent from desktop are retired with ack_busy_X. Probably
> this indicates that laptop does respond on the wire.
> Hovever, laptop doesn't see the packets in the receive patch.
> 
> 3. All packets sent by laptop just disappear.
> 
> 4. AR request DMA channel on laptop's OHCI status register doesn't
> indicate anything suspicios (last ack is ack_pending, no 'dead' flag),
> however the 'wake' flag is set.
> 
> 5. Cable removal results in bus reset and never ending storm of busreset
> interrupts on the laptop.

Do you know whether these resets are forced by core-card.c's bm_work or come
from hardware or both?

> 5. Trying to reload the OHCI module on laptop results in failure to
> reset the device.
> 
> 6. s2ram + firewire-ohci module reload help restore the device.
> 
> My current guess is that there is some race in DMA channels, which is
> triggered by concurrent TX/RX use.
> Stefan Richter suggests that there is a race between stopping the DMA
> and waking the controller.

Well, at least I would suggest that Ricoh controllers are somewhat peculiar.
On my controllers I can bring down the DMAs too (haven't looked at the DMA
status bits in that situation yet) but "only" need driver unbind/bind for
recovery.
-- 
Stefan Richter
-=====-==-=- =-== -==--
http://arcgraph.de/sr/



