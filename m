From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: 2.6.0-test7 nforce2 ipod problem
Message-ID: <NDBBLGIKBJENLAMOLFHGMENIDJAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <20031028151602.GD7904@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 28 07:45:29 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

>
> Since his problem is entirely the fact that the 1394bus does not even
> report that the device is there (not even a selfid), connecting the PC's
> will give some additional info. At that level they are speaking the
> exact same protocol (1394 bus level stuff).

Very true. That's just bus resets and tree configuration. It's all hardware.
It should work for what he wants.

FYI - We've seen this sort of thing based on the Phy used in certain boxes.
It appears to be caused by electrical levels on the 1394 bus. In a couple of
cases we have used non-standard bus termination, or mucked with the TPBias
level a bit, and gotten misbehaving devices to work better. Possibly the
iPod is doing something like this? It's possible/probable that Apple is
using their own hardware in the iPod? They have their own Phys, but if it's
a new revision it could be a bit flaky. That, or more likely the Phy used on
the nForce board is causing the same sort of problem.

That said, it's possible that the second PC could be extra good, and the
nForce might pick it up, making it look like it's the iPod causing the
problem when it's really the Phy being used on the nForce board.

Andrew - can you tell who's Phy is on this motherboard? I'm assuming that
nVidea did not integrate the Phy into their chipset and are using some
external Phy?

I'm especially interested as I was going to order an nForce board today. My
74 year old dad is jumping ship and coming over to Linux!

>
> You know, that's been gone a long while. That problem was a race
> conditition in the code that waited for a packet to timeout. It was a
> really long standing bug, enhanced by several other new bits of code,
> and worsened by increasingly faster machines over time, not to mention
> more agressive scheduling in the kernel. Check revision 1014 in the
> repo.
>
> If you are still seeing this problem with latest code, let me know.

No, I'm not, but the really offending drives have left my possession and
actually I'm not using Linux 1394 much at all in my studio right now. (I
used it extensively under Windows though, so I know I will use it one of
these days under Linux.)

It's good to know you solved that problem. It was there for a long, long
time.

Thanks for the info!





