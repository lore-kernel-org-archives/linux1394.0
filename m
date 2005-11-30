From: Wolfgang Pfeiffer <roto@gmx.net>
Subject: Re: Addendum III (Promised: the last one :) Re: [PPC] 2.6.14.1: Loading FireWire disk fails. [ ... ]"
Message-ID: <20051130210420.GC2891@localhost>
References: <20051113181401.GA3038@localhost> <20051126204300.GB2901@localhost> <20051126221454.GD2901@localhost> <4389C6EE.1070800@s5r6.in-berlin.de> <20051127171731.GA2899@localhost> <438A4476.9010601@s5r6.in-berlin.de> <20051129232728.GA3267@localhost> <438D6611.4030000@s5r6.in-berlin.de> <20051130191603.GA2891@localhost> <438E06CA.9080106@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <438E06CA.9080106@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 30 13:05:06 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Nov 30, 2005 at 09:08:42PM +0100, Stefan Richter wrote:
> Wolfgang Pfeiffer wrote:

> >BTW:
> >
> >Today I remembered again that the whole SCSI disk in its case fell
> >down from my table, about 70 cm (not a yard) high, on a thick,
> >relatively soft carpet on the floor. This happened about 6 months
> >ago. Nothing broke, as far as I can say, and the disk still worked
> >even after that leap from my desk ... but who knows ...
> 
> From the picture that you made of the board I take it that it is a 2.5" 
> drive. These are built to survive such drops, unless it was still 
> spinning. However if the drop had caused a defect, it would have most 
> likely been noticable immediately after the drop.

I'm 99 % sure the disk was completely shut down and powered off.

And I made another picture of the disk, from the top side (this time
only about 76 KB ... :)  .... :

http://wolfgangpfeiffer.com/scsi.top.jpg

Sorry for the flash light, blurring parts of the image ...

Please note the 2 Firewire connectors on the left-hand side of the
disk/picture: One near the upper edge, the second near the bottom edge
of the board.  Between these 2 connectors you can see the DC/USB bus
power switch (below the upper side SCSI connector) and below that a DC
connector (4.5 V)

The DC/USB switch lets me choose whether to power the disk either from
an adapter, or via the USB connector at the computer.

And yes: The label says "HITACHI" ... :)
"Hitachi and LSI Logic forge technology alliance":
http://www.lsilogic.com/news/corporate_news/1999_10_11.html

Sorry: You probably already know the latter ...

>        [ .... ] 
> ...
> >APPEND_TO_VERSION = -untouched
> >might be Debian specific, and ignored by make. Perhaps.
> >Not being sure on that .... 
> 
> I am using Linus' releases and cannot find any file containing 
> APPEND_TO_VERSION in the tree.

Yes, I also use kernel-org releases, but instead of doing a "make" I
enter "make-kpkg" (Debian utility) to compile the kernel, something like this:

time MAKEFLAGS="CC=gcc-4.0"  fakeroot make-kpkg --append-to-version=-untouched --revision 20051116 kernel_image

See the "--append-to-version=-untouched" part? That's responsible,
too, for the specific print of a version to the resulting kernel, and
the accompanying modules directory .. and this version is printed also
to the conf.vars file .... IINM, that is ... :)

Next time I change conv.vars differently, and manually .. :)

Thanks a lot ...

Regards
Wolfgang 

-- 
Wolfgang Pfeiffer
http://profiles.yahoo.com/wolfgangpfeiffer

Key ID: E3037113
Key fingerprint = A8CA 9D8C 54C4 4CC1 0B26  AA3C 9108 FB42 E303 7113



