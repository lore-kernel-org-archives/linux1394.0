From: Ben Collins <bcollins@debian.org>
Subject: Re: disable one 1394 adapter?
Message-ID: <20040310180059.GN16853@phunnypharm.org>
References: <404DE1D3.9050201@controlnet.com> <1078934564.1767.5.camel@marksmusic.myvnc.com> <20040310171855.GM16853@phunnypharm.org> <404F58E9.1030809@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <404F58E9.1030809@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 10 10:35:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Mark Knecht <markknecht@comcast.net>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

> >>This machine is using 5-7% CPU time dealing with bad interrupts coming
> >>from a Sound Blaster 1394 port that is supposedly OHCI but the Linux
> >>stack doesn't handle correctly. I'd really like to find a way to tell
> >>the 1394 stack jsut to not use the card.
> >>
> >>I'm on a 2.4.25 kernel.
> >
> >
> >The only thing I know of is to hardwire ohci1394.c to ignore this
> >device.
> >
> 
> Ben,
>    Thanks for the response. That's a disappointing answer for a 
> non-programmer like me, and frankly I'm a bit surprised. A very useful 
> feature in Windows' Hardware Manager is to manage the driver for a given 
> card, including the ability to completely disable a card if necessary. I 
> guess Linux, at least in the global sense, has no cabilities like this?

Well, this would be an option of the PCI layer. I would look at the
sysfs stuff in 2.6. No sure what to do in 2.4. Maybe there is some PCI
option to disable certain devices. Not sure.

>    Anyway, thanks for the response. I guess I probably have no 
> realistic option other than to remove the card completely and lose sound 
> if I want 1394 support, other than working with you or someone else to 
> debug what's really wrong with this thing. I apparently am not the only 
> person who has reported problems with this card.

Can you give me details of this card? I'm not beyond buying one just to
fix it.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



