Message-ID: <3F80362B.3090208@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Incremental Bus Scan
References: <3F7765DB.1010801@bitplanet.net>	 <1064798102.3556.123.camel@dell>  <3F788732.8090707@bitplanet.net>	 <1064868442.6656.265.camel@stevek.sncorp.intranet.com>	 <3F78B162.7030200@bitplanet.net>	 <1064883610.6656.459.camel@stevek.sncorp.intranet.com>	 <3F79BA9A.1000206@bitplanet.net>	 <1064947182.6656.508.camel@stevek.sncorp.intranet.com>	 <1065045998.6656.569.camel@stevek.sncorp.intranet.com>	 <3F7C9A69.1090805@bitplanet.net> <1065137416.6656.679.camel@stevek.sncorp.intranet.com>
In-Reply-To: <1065137416.6656.679.camel@stevek.sncorp.intranet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct  5 08:19:03 2003
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Steve Kinneberg wrote:
> On Thu, 2003-10-02 at 14:36, Kristian H=C3=B8gsberg wrote:
> [...]
>=20
>>>Basically, this shows that there is a possibility that an updated config
>>>rom will not be read if the initiated_reset bit is used to determine
>>>which node need to be checked.
>>
>>I'm wondering if the self ID generation part of the self ID count=20
>>register was incremented twice in case 3.  The OHCI controller asserts=20
>>the bus reset interrupt throughout the bus reset, tree identify and self=
=20
>>ID phase, so even if there were two bus resets, only one interrupt would=
=20
>>be triggered.  If the generation was incremented twice, we could still=20
>>detect that something fishy was going on, and use the catch-all=20
>>mechanism where we re-read all bus info blocks.
>=20
> This is really just a guess, but I suspect that its a physical layer
> only thing.  It'll take more specialized equipment that what I have
> available to determine this.

I was specifically referring to bits 16-23 in the "Self ID Count=20
Register", offset 0x68 (section 11.2 in the OHCI 1.1 specification).=20
The specification says: "The value in this field increments each time a=20
bus reset is detected."  If it is a PHY-only thing as you suggest, this=20
register is only incremented once. However, if the PHY signals two=20
bus-reset events to the link in case 3, this register would increment=20
twice.  The 1394 standard says about PHY event indications (see section=20
4.1.1.3) that "More than one BUS_RESET_START can be generated before the=20
BUS_RESET_COMPLETE event is generated."  So even if software only gets=20
one interrupt (because the bus reset interrupt can't be cleared before=20
the self ID phase completes), the "Self ID Count Register" in the link=20
layer may be updated twice.

This should be easy to check: change your test program to also print out=20
the self ID generation count bits from the "Self ID Count Register" and=20
re-run the test.  I would do this myself, but I dont have a setup with=20
two similar machines with OHCI-controllers readily available.

[...]

> I'm starting to come to the conclusion that its not as big of a deal as
> I started making it out to be.  The window of opportunity to miss an
> initiated_reset indication is somewhere under 250 us in my test cases
> (may be a little larger for large node counts).  As strange as it may
> sound, increasing the time from power up to issuing a bus reset due to
> config rom changes will actually help prevent the problem.
>=20
> It's probably safe to do as P1394.1 suggests.  The chances of a problem
> arising is pretty small even in an embedded system that must handle
> unattended power cycles.
>=20
> Sorry if I caused any trouble.

Not at all, it's been a very valuable discussion.  I've come to=20
understand the issues and corner cases of the bus reset mechanism much=20
better.  Even with the limitations of the algorithm that we've=20
discussed, I also agree that the window is sufficiently small, and in=20
practice the problem will not occur.

regards,
Kristian




