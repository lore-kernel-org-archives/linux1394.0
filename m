From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: 200GB WD drive only 137GB usable
Message-ID: <NDBBLGIKBJENLAMOLFHGCEDKBLAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <20030313222336.GB563@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 13 14:45:09 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Ah, interesting.

I found this on another box, not using the 911. It's Serial ATA stuff...

"Compliant with ATA/ATAPI-6 (LBA48, PIO Mode 0-4, DMA Mode 0-2, Ultra DMA/66
Mode 0-4). "

I suppose this means you need an ATAPI-6 compliant device to get LBA48
support?

Not too sure....

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Ben
> Collins
> Sent: Thursday, March 13, 2003 2:24 PM
> To: Linux1394-Devel
> Subject: Re: 200GB WD drive only 137GB usable
>
>
> On Thu, Mar 13, 2003 at 11:02:55PM +0100, Martin Mueller wrote:
> > Hi,
> >
> > first of all my thanks to all of the ieee1394 developers for their
> > good work. I'm one of those numerous people you never hear of, until
> > they run into a problem ... :-)
> >
> > I use Linux-ieee1394 only to access sbp-2 drives (IDE -> firewire).
> >
> > Today I got a 200GB Western Digital drive from a friend to copy him a
> > debian mirror onto it. Sticking it into my external DataFab FireWire
> > enclosure and into the bus, the Linux kernel recognizes the disk only
> > as an 137GB drive (268435455 sectors).
> >
> > The bridge is an Oxford Semiconductor 911, so my question is, what is
> > the reason, the disk shows only up as a 137GB drive? Is it the Oxford
> > bridge, SCSI stack or the sbp2 module?
> >
> > If it's the oxford bridge, then my question is if there are any
> > firewire <-> ide bridges, that support larger disks than 137GB?
>
> It's the bridge. You need to find one that supports LBA48. I don't know
> of any personally.
>
> --
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> Deqo       - http://www.deqo.com/
>
>
> -------------------------------------------------------
> This SF.net email is sponsored by:Crypto Challenge is now open!
> Get cracking and register here for some mind boggling fun and
> the chance of winning an Apple iPod:
> http://ads.sourceforge.net/cgi-bin/redirect.pl?thaw0031en
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>
>





