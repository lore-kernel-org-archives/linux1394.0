From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: [PATCH] make nforce2 firewire work on Epox 8RDA+ motherboards
Message-ID: <NDBBLGIKBJENLAMOLFHGGEONDJAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <20031028221658.GI7904@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 28 15:29:02 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

> >
> > Basically, it just turns off the Disabled bit for each firewire
> port on the PHY device.
>
> Does this have any side affects? (please don't cross post to LKML,
> there's no need)
>

There could be. If you had a misbehaving device, somewhat along the lines of
the Dead Phy device I described earlier, then that device can create a never
ending stream of bus resets. (I've seen this on one device when hooked to
one of our Phys. That's how I learned about it.) In that case you want to
disable the port (turn off TPBIAS) so that the bus resets are terminated.
Disabling the power turns off TPBIAS and stops the unpowered device from
causing the bus reset problems. Turning it on all the time for all devices
may eventually run into this issue.

To be clear, in the Dead Phy case, the real problem isn't the Realtek device
or Andrew's motherboard, but rather some misbehaving unpowered device at the
other end of the cable when it's not receiving power but is receiving
TPBIAS. The iPod does not seem to be misbehaving in this manner, but some
devices do.

In Andrew's case, the problem seems to be that his system probably assumes
that the attached device will be self powered. It isn't, so for whatever
reason his BIOS (or your stack) doesn't power up the port to see if anything
is attached. If it did power the port, then it would see the iPod and
everything would work. (And that's what his patch does.)

A better solution (than turning the port on all the time) would be to look
for the connect detect bit in the Phy to see if anything is connected. If it
isn't, leave the power off. If it is, then power up the port and see if that
device responds. If it doesn't, then power the port down and wait for it to
generate TPBIAS. If you power up the port and go into a bunch of resets, or
the device at the other end doesn't respond, then power it back down and
forget about it. (but write some messages somewhere for debug purposes.)
When you see TPBIAS received, power up the port as per his patch. (i.e. -
enable the port)

I think that 1394a Phys have all the capabilities required to do this. They
may even generate an interrupt to the link when the right set of things
happen.

This is all probably reinventing (incorrectly) the power management parts of
1394-2000.

<Pseudo code not tested...>

Anyway, I'm excited that Andrew found a solution that works for him, and
maybe for others later.

Cheers,
Mark





