Subject: Re: Incremental Bus Scan
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <3F80362B.3090208@bitplanet.net>
References: <3F7765DB.1010801@bitplanet.net>
	 <1064798102.3556.123.camel@dell>  <3F788732.8090707@bitplanet.net>
	 <1064868442.6656.265.camel@stevek.sncorp.intranet.com>
	 <3F78B162.7030200@bitplanet.net>
	 <1064883610.6656.459.camel@stevek.sncorp.intranet.com>
	 <3F79BA9A.1000206@bitplanet.net>
	 <1064947182.6656.508.camel@stevek.sncorp.intranet.com>
	 <1065045998.6656.569.camel@stevek.sncorp.intranet.com>
	 <3F7C9A69.1090805@bitplanet.net>
	 <1065137416.6656.679.camel@stevek.sncorp.intranet.com>
	 <3F80362B.3090208@bitplanet.net>
Message-Id: <1065376522.29126.8.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct  5 10:59:10 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Sun, 2003-10-05 at 08:18, Kristian H��gsberg wrote:
[...]
> I was specifically referring to bits 16-23 in the "Self ID Count 
> Register", offset 0x68 (section 11.2 in the OHCI 1.1 specification). 
> The specification says: "The value in this field increments each time a 
> bus reset is detected."  If it is a PHY-only thing as you suggest, this 
> register is only incremented once. However, if the PHY signals two 
> bus-reset events to the link in case 3, this register would increment 
> twice.  The 1394 standard says about PHY event indications (see section 
> 4.1.1.3) that "More than one BUS_RESET_START can be generated before the 
> BUS_RESET_COMPLETE event is generated."  So even if software only gets 
> one interrupt (because the bus reset interrupt can't be cleared before 
> the self ID phase completes), the "Self ID Count Register" in the link 
> layer may be updated twice.
> 
> This should be easy to check: change your test program to also print out 
> the self ID generation count bits from the "Self ID Count Register" and 
> re-run the test.  I would do this myself, but I dont have a setup with 
> two similar machines with OHCI-controllers readily available.

Actually, you can use quite different machines for the test programs. I
used a 200MHz PPC embedded evaluation board with an OHCI card for one
machine and a 1.6GHz Athlon as the other machine in my testing.

- Steve




