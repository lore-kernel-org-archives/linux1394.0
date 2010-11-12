Subject: Re: [PATCH] firewire: net: rate-limit log spam at transmit failure
From: Maxim Levitsky <maximlevitsky@gmail.com>
In-Reply-To: <4CD7BC78.1040601@ladisch.de>
References: <tkrat.01ca17fba0508ae0@s5r6.in-berlin.de>
	<tkrat.1b9925fa1d199c23@s5r6.in-berlin.de>
	<4CD7BC78.1040601@ladisch.de>
Date: Fri, 12 Nov 2010 06:49:54 +0200
Message-ID: <1289537394.15161.20.camel@maxim-laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Mon, 2010-11-08 at 10:01 +0100, Clemens Ladisch wrote:
> Stefan Richter wrote:
> > BTW, I tried with four instead of two pages as firewire-ohci's AR buffer
> > but it did not improve the situation.
> 
> The current algorithm does not support more than one split packet in
> a single tasklet execution, so using more than two pages might corrupt
> packets.
> 
> > With FW800 connections with 4kB sized packets --- e.g. in the
> > forensics use case or in case of fw-net with increased MTU --- we
> > actually might want a larger AR buffer.
> 
> Packets with a 4 KB payload are (with header and trailer) larger than
> one page, so the current algorithm cannot handle them.
> 
> My AR rewrite should be finished Real Soon Now™.
Waiting very eagerly for this.

With help of Stefan Richter's patches, firewire networking really works
fine here, except one thing that is likely won't be able to fix alone.

The problem is that under specific circumstances, the ohci controller in
my notebook completely dies.

The facts I gathered so far:

1. Hardware: the laptop has cardreader + firewire combo, the, Ricoh Co
Ltd R5C832. The desktop has the TI TSB43AB22A stand alone chip.

2. Laptop can push UDP packets at around 180 Mbit's with current stack,
desktop can send UDP packets up to 280 Mbits/s. Both sides support wire
speeds up to S400, and it is the speed used.


3. Running UDP streams from/to laptop and even both don't result in any
problems (of course with latest Stefan Richter's patches).


4. Sending TCP stream from laptop to desktop works fine too, however the
other direction, this is desktop->laptop literally hoses the laptop OHCI
controller after mere 10~20 seconds.


Symptoms after the freeze:

1. Nothing can be transmitted/received.

2. All packets sent from desktop are retired with ack_busy_X. Probably
this indicates that laptop does respond on the wire.
Hovever, laptop doesn't see the packets in the receive patch.

3. All packets sent by laptop just disappear.

4. AR request DMA channel on laptop's OHCI status register doesn't
indicate anything suspicios (last ack is ack_pending, no 'dead' flag),
however the 'wake' flag is set.

5. Cable removal results in bus reset and never ending storm of busreset
interrupts on the laptop.


5. Trying to reload the OHCI module on laptop results in failure to
reset the device.

6. s2ram + firewire-ohci module reload help restore the device.

My current guess is that there is some race in DMA channels, which is
triggered by concurrent TX/RX use.
Stefan Richter suggests that there is a race between stopping the DMA
and waking the controller.

I myself hope that maybe your AR/AT rewrite will help, or at least rule
out this code as a cause of this nasty problem.

Best regards,
	Maxim Levitsky




