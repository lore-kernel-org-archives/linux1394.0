Message-ID: <001901c2c7e0$b458b7b0$1f00a8c0@FujitsuLaptop>
Reply-To: "Rishi Viner" <rishiviner@pavement.com.au>
From: "Rishi Viner" <rishiviner@pavement.com.au>
References: <006e01c2aa72$17344390$1f00a8c0@FujitsuLaptop> <1040648119.1164.6.camel@hobbes.tele.ucl.ac.be> <20021223150023.GS504@hopper.phunnypharm.org> <1040663100.1163.60.camel@hobbes.tele.ucl.ac.be>
Subject: Re: video1394 driver problems with DCAM camera (Basler)
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 29 13:53:03 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: hogue@cs.yorku.ca
Cc: linux1394-devel@lists.sourceforge.net

Andrew,

We have had a similar problem here with a machine with 1Gb of RAM and got
the following advice from the list. 896M is better than 512!

Good Luck,

Rishi Viner.

----- Original Message -----
From: "Damien Douxchamps" <d.douxchamps@tele.ucl.ac.be>
To: "Ben Collins" <bcollins@debian.org>
Cc: "Rishi Viner" <rishiviner@pavement.com.au>;
<linux1394-devel@lists.sourceforge.net>; "David Ergo" <ergo@tele.ucl.ac.be>
Sent: Tuesday, December 24, 2002 4:05 AM
Subject: Re: video1394 driver problems with DCAM camera (Basler)


Hi Ben, all,

We have several computers here, and all computers with more than 1GB or
more have more than erratic results: no image, system lockup,...

If I add the parameter 'mem=896M' at the kernel boot, everything is
fine. If I recompile the kernel without hi memory support, everything is
fine again.

There was a thread about this initiated by David Ergo some time ago on
libdc1394-devel, and the conclusion, IIRC, was that video1394 was using
old-style DMA while a new PCI API is now available. I don't know much
about these kernel innards stuff so I can't help much more...

Damien




