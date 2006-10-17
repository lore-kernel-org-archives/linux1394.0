Message-ID: <45354696.9080203@s5r6.in-berlin.de>
Date: Tue, 17 Oct 2006 23:09:42 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: RFC: raw1394 security sandbox patch
References: <200609241701.23365.dan@dennedy.org>
	<4518E697.5050503@s5r6.in-berlin.de>
	<200609270026.30176.dan@dennedy.org>
	<451AAF5A.50303@s5r6.in-berlin.de>
In-Reply-To: <451AAF5A.50303@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I wrote on 2006-09-27:
[deny asynchronous (write) access to SBP-2 target CSRs]
> So it all comes with costs. Therefore a security-wise weaker but simpler
> to code static check shouldn't be ruled out yet. I will probably need a
> few days until I can check the SBP-2 target agents' address spaces
> around here.

Here we go.

SBP-2 reserves 8 bytes for the management agent register and 32 bytes
for the fetch agent registers (command block registers) per logical
unit. SBP-3 reserves 64 bytes for the fetch agent registers plus space
for the fast_start register, again per logical unit. I read that some
Oxford SBP-2 bridges implement SBP-3's fast_start register but I didn't
find it on my devices.

Although I am referring to chip types, the actual locations of CSRs
depend of course on firmware.

INIC-2430F:
	management agent register:  fffff0010020
	fetch agent registers:      fffff0010000

INIC-2430L, two LUs:
	management agent register:  fffff0010020
	fetch agent registers:      fffff0010000
	management agent register:  fffff0010020
	fetch agent registers:      fffff0010040

OXFW911:
	management agent register:  fffff0030000
	fetch agent registers:      fffff0100000

OXFW912:
	management agent register:  fffff0030000
	fetch agent registers:      fffff0100000

OXUF922:
	management agent register:  fffff0030000
	fetch agent registers:      fffff0100000

PL-3507:
	management agent register:  fffff0010000
	fetch agent registers:      fffff0010020

Symbios/LSI(?) bridge in an older CD-RW:
	management agent register:  fffff0030000
	fetch agent registers:      fffff0010000

Symbios(?) bridge in another older CD-RW:
	management agent register:  fffff0030000
	fetch agent registers:      fffff0010000

TSB42AA9:
	management agent register:  fffff0010000
	fetch agent registers:      fffff0010020

TSB42AA9A:
	management agent register:  fffff0010000
	fetch agent registers:      fffff0010020

Quite a mixed bag.
-- 
Stefan Richter
-=====-=-==- =-=- =---=
http://arcgraph.de/sr/



