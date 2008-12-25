Subject: Re: firewire-cdev ABI: how to choose iso streaming speed?
From: Damien Douxchamps <ddsf@douxchamps.net>
In-Reply-To: <49521A8B.1090804@s5r6.in-berlin.de>
References: <49521A8B.1090804@s5r6.in-berlin.de>
Date: Thu, 25 Dec 2008 13:31:00 +0900
Message-Id: <1230179460.5574.32.camel@spiff>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Hello Stephan,

On Wed, 2008-12-24 at 12:18 +0100, Stefan Richter wrote: 
> Hi all,
> 
> none of the existing Linux kernel-to-userspace ABIs allow an initiator
> program to figure out at which maximum speed an isochronous talker
> (remote or local) can be configured (so that the intended listeners are
> actually able to receive anything).
> 
> The ieee1394 driver still maintains the 1394-1995 SPEED_MAP CSR
> (declared obsolete in 1394a-2000) but this only contains info derived
> from self IDs and is therefore useless
>   - if link speeds differ from PHY speeds,
>   - if pairs of 1394b PHYs are present.
> firewire-core does not implement SPEED_MAP.
> 
> Exporting the maximum possible speed between the local node's link and
> any remote link would be simple because the kernel already has this
> information; the only non-trivial part of that would be how to extend
> the ABI for this purpose.

That'd be cool to have...

> Exporting the maximum possible speed between an arbitrary pair of links
> would be more involved because then we would have to read PHY registers.
> However, this information seems less interesting since the possible
> speed between link A and link B cannot be lower than the
> minimum(possible speed between local link and link A, possible speed
> between local link and link B).

IMHO this second calculation would not be very interesting for
libdc1394.

> Do I see a problem where there is none?  How do FFADO and libdc1394
> approach this issue?

We don't do any verification in libdc1394, at least for what the linux
code is concerned. We only get the maximum camera speed and hope that
the link to the host supports that speed. Of course a user can set the
speed of the camera if he knows that there is a weak element (e.g. 1394a
hub between 1394b devices) but this is a manual operation.

-- 
Damien 高原 Douxchamps    http://damien.douxchamps.net/




