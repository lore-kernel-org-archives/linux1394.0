Subject: Re: [PATCH 0/4] AR fixes
From: Maxim Levitsky <maximlevitsky@gmail.com>
In-Reply-To: <4CC55099.1060602@ladisch.de>
References: <4CC55099.1060602@ladisch.de>
Date: Wed, 27 Oct 2010 05:14:13 +0200
Message-ID: <1288149253.4830.5.camel@maxim-laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>, Freddie Witherden <freddie@witherden.org>

On Mon, 2010-10-25 at 11:40 +0200, Clemens Ladisch wrote: 
> drivers/firewire/ohci.c |   88 +++++++++++++++++++++++++++++-----------
>  1 file changed, 65 insertions(+), 23 deletions(-)
> 
> As it turns out, what breaks asynchronous transfers is the asynchronous
> reception code which writes over everybody else's memory.
> 
> Only the first two patches are for bugs that occur in practice; the
> third one is interesting because it also speeds up the AR tasklet
> a little; the fourth one is theoretical.
> 
> The ar_context_tasklet() function is way too complex now; I'm going to
> rewrite it completely.

Wow!

This patchset really turns firewire networking from a complete
trainwreck to fully working driver.

Tested transfers between my two systems (laptop and desktop).
Desktop runs 2.6.36 + your patches, laptop runs mainline + your patches.

Note that I have a flacky firewire connection.
Its not the cable failt probably, but the connector on my laptop wasn't
used for a year, and then probably grew corrosion or something like
that. These 4-pin connectors are so small.
The cable is also quite thick and heavy.
When I let it hang it presses on the socket, and connection mostly
works.

The results of the test (for tests I used a TCP stream setup by netcat).


laptop->desktop: speed 190 Mbits/s. very stable. No errors in the logs
(tested for more that 2 minutes)

desktop->laptop: - speed varies between 230 to 100 

laptops logs lot of messages like that:
[  679.400282] firewire_net: fwnet_write_complete: failed: 11
[  679.400304] firewire_net: fwnet_write_complete: failed: 11
[  684.060151] firewire_net: fwnet_write_complete: failed: 11
[  685.060144] firewire_net: fwnet_write_complete: failed: 11
[  686.060152] firewire_net: fwnet_write_complete: failed: 11


Eventually speeds drops to 0, and firewire controller seems to be
completely hosed.

Logs start to show this:

[  704.540121] firewire_net: fwnet_write_complete: failed: 13
[  705.540140] firewire_net: fwnet_write_complete: failed: 13
[  706.540154] firewire_net: fwnet_write_complete: failed: 13
[  707.550207] firewire_net: fwnet_write_complete: failed: 13
[  708.550071] firewire_net: fwnet_write_complete: failed: 13

sudo modprobe -r firewire_ohci && sudo modprobe firewire_ohci results in
long delay and this, which means that device is hosed.

...
[  807.900214] firewire_net: fwnet_write_complete: failed: 13
[  808.900104] firewire_net: fwnet_write_complete: failed: 13
[  878.220259] firewire_ohci 0000:07:00.0: PCI INT A disabled
[  878.220279] firewire_ohci: Removed fw-ohci device.
[  911.628234] firewire_ohci 0000:07:00.0: PCI INT A -> GSI 20 (level,
low) -> IRQ 20
[  921.640184] firewire_ohci: Failed to reset ohci card.
[  921.640278] firewire_ohci 0000:07:00.0: PCI INT A disabled
[  921.640327] firewire_ohci: probe of 0000:07:00.0 failed with error
-16

Suspend to ram cycle helps.

So now firewire-net is in par with eth1394, and so old stack can really
rest in peace.



Huge thanks,
	Best regards,
		Maxim Levitsky





