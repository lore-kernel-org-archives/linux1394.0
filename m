Date: Sun, 7 Dec 2008 11:02:17 +0100
Subject: Re: libraw1394-2.0.1?
Message-ID: <20081207100217.GZ2348@ltw.loris.tv>
References: <20081201212732.GH2348@ltw.loris.tv>
	<27dd34e60812011331q21debf98occce635059ecf6b2@mail.gmail.com>
	<20081201213914.GI2348@ltw.loris.tv>
	<27dd34e60812011459w13379762qa14d030816b7598d@mail.gmail.com>
	<20081202012742.GL2348@ltw.loris.tv>
	<27dd34e60812062321m33f98369m7ed67a416d347d5@mail.gmail.com>
	<493B987A.9010504@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <493B987A.9010504@s5r6.in-berlin.de>
From: adi@drcomp.erfurt.thur.de (Adrian Knoth)
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Dan Dennedy <dan@dennedy.org>

On Sun, Dec 07, 2008 at 10:33:46AM +0100, Stefan Richter wrote:

Hi!

> >>     Do you have an idea/guess? s5r6 adviced to check for IR, at least
> >>     we have some: http://adi.loris.tv/iso-callbacks (around 00:05:42)
> > Hmm, dvgrab and Kino use poll and have been working for DV for
> > isochronous including transmission in Kino. So, fundamentally it
> > should be working. Maybe there is something in the way ffado is
> > initializing iso that is hitting a bug. Or is this specifically for
> > multiple handles and calling the handler on each one?
> 
> With dvgrab --- but not with kino ---, there is still this problem that
> VIA VT630x in OHCI 1.0 mode stop their DMA context after one or a few

> Adrian, which controller(s) are you using?

02:04.1 FireWire (IEEE 1394): Texas Instruments PCIxx12 OHCI Compliant
IEEE 1394 Host Controller


So that's probably not related to the VIA OHCI-1.0 problem.


Ciao

-- 
mail: adi@thur.de  	http://adi.thur.de	PGP/GPG: key via keyserver

Error in operator: add beer



