From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: 200GB WD drive only 137GB usable
Message-ID: <NDBBLGIKBJENLAMOLFHGOEDHBLAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <20030313220255.GA1396@cicero.werkleitz.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 13 14:16:06 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Martin Mueller <mm@sig21.net>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Martin,
   While we wait for an answer...

1) What does the drive do under some other OS?

2) Can you partition the drive and get all 200MB in two 100MB partitions?

Mark

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Martin
> Mueller
> Sent: Thursday, March 13, 2003 2:03 PM
> To: Linux1394-Devel
> Subject: 200GB WD drive only 137GB usable
> 
> 
> Hi,
> 
> first of all my thanks to all of the ieee1394 developers for their
> good work. I'm one of those numerous people you never hear of, until
> they run into a problem ... :-)
> 
> I use Linux-ieee1394 only to access sbp-2 drives (IDE -> firewire).
> 
> Today I got a 200GB Western Digital drive from a friend to copy him a
> debian mirror onto it. Sticking it into my external DataFab FireWire
> enclosure and into the bus, the Linux kernel recognizes the disk only
> as an 137GB drive (268435455 sectors). 
> 
> The bridge is an Oxford Semiconductor 911, so my question is, what is
> the reason, the disk shows only up as a 137GB drive? Is it the Oxford
> bridge, SCSI stack or the sbp2 module?
> 
> If it's the oxford bridge, then my question is if there are any
> firewire <-> ide bridges, that support larger disks than 137GB?
> 
> Thanks in advance!
> 
> bye
>   MM
> --
> The day Microsoft makes something that doesn't suck is probably
> the day they start making vacuum cleaners.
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




