Message-ID: <46D315ED.10507@s5r6.in-berlin.de>
Date: Mon, 27 Aug 2007 20:20:29 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Firewire lockup on 2.6.22.3 in SMP but not UP, old drivers
References: <200708261939.l7QJdpqb000314@cichlid.com>	<46D1E6C2.3040207@s5r6.in-berlin.de>	<op.txottqqv9zd2pf@mail.cichlid.com>	<46D26A5C.4090201@s5r6.in-berlin.de>	<59ad55d30708271004y6fbfa1a0j11d02d74d24d16c@mail.gmail.com>	<op.txqa8ntc9zd2pf@mail.cichlid.com>
	<59ad55d30708271102u4d2d6629ra13fd8daeeb1d0a1@mail.gmail.com>
In-Reply-To: <59ad55d30708271102u4d2d6629ra13fd8daeeb1d0a1@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Burgess <aab@cichlid.com>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
> On 8/27/07, Andrew Burgess <aab@cichlid.com> wrote:
>> On Mon, 27 Aug 2007 10:04:52 -0700, Kristian Høgsberg <krh@bitplanet.net>
>> wrote:
>>> As for the streaming problem, you may hit a limitation in the new
>>> stack with your VIA chipsetl; at this point, iso reception requires an
>>> OHCI 1.1 chipset and the VIA 6303 is only 1.0 compliant.  I have a
>>> TODO-item left to implement a software fallback for OHCI 1.0 cards, I
>>> hope I can get some time to actually do that soon.
>> Do you happen to know of a brand of addin card that uses a 1.1 chipset?
>> Sadly, the one I just bought is also a 6303
> 
> I have a LaCie card that uses a TI chipset, but I don't have much more
> data than that.  I suspect different vendors switch chipsets as they
> see fit.
> 
>> Also, for new motherboards, are there onboard chipsets to seek or avoid
>> for 1394?
> 
> Not really.  Again, the VIA 6303 is the one "modern" OHCI chipset I
> know of that's not 1.1 compliant, so if you're going to do DV/MPEG2
> reception, I would avoid that.

Andrew, relax.  I've got a "FireWire (IEEE 1394): VIA Technologies, Inc.
IEEE 1394 Host Controller (rev 80)" like you reported in your initial
post.  This revision says it is OHCI 1.10.  But I haven't actually tried
dual buffer mode on it yet, which AFAIU is the OHCI 1.10 feature that
the new stack currently wants.

I've also got three "FireWire (IEEE 1394): VIA Technologies, Inc. IEEE
1394 Host Controller (rev 46)".  They all are OHCI 1.0.  And an older
card with NEC chip here is OHCI 1.0 too.

A somewhat costly way to ensure that a card is OHCI 1.1 compliant or
(and) has a TI link layer controller is to get a 1394b card.  ;-)
-- 
Stefan Richter
-=====-=-=== =--- ==-==
http://arcgraph.de/sr/



