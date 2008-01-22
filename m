Message-ID: <47966356.5050605@s5r6.in-berlin.de>
Date: Tue, 22 Jan 2008 22:42:46 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Implementing a SBP2 device on Linux
References: <C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8A@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>	<478F8AA0.4070607@s5r6.in-berlin.de>
	<C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8D@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>
	<4790A1A3.3060900@s5r6.in-berlin.de>
	<4790A441.7050401@s5r6.in-berlin.de>
	<C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8E@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>
	<C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F94@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>
In-Reply-To: <C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F94@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: John Bowen <jbowen@BlackbirdTech.com>
Cc: linux1394-devel@lists.sourceforge.net

John Bowen wrote:
> The device, , did not respond within the timeout period.

You could enable "excessive debugging output" in the ieee1394 kernel
driver configuration to see requests and responses from the Windows box
and from your target.

> Output of csr_dump:
> 
> Node 0xffc0
> 
> IRMC = 0    CMC = 0    ISC = 0    BMC = 0    PMC = 0
> CYC_CLK_ACC = 255
> MAX_REC = 5 (64 bytes)    MAX_ROM = 0 (4 bytes)
> GENERATION = 0    LINK_SPD = 2 (S400)
> EUI = 0001a395000208fe (Vendor = 0001a3)
> 
> 0414: ROOT DIRECTORY:          offset = 00000414
>     0414: len = 0004
>     0418: IMMEDIATE:  key = 03   value = 0001a3
>     041c: LEAF:       key = 01   offset = 00000450
>         0450: len = 0009  (36 bytes)
>         0454: data = 00000000  ....
>         0458: data = 00000000  ....
>         045c: data = 47656e65  Gene
>         0460: data = 72696300  ric.
>         0464: data = 00000000  ....
>         0468: data = 00000000  ....
>         046c: data = 00000000  ....
>         0470: data = 00000000  ....
>         0474: data = 00000000  ....
>     0420: IMMEDIATE:  key = 0c   value = 0083c0
>     0424: DIRECTORY:  key = 11   offset = 00000428
>         0428: len = 0009
>         042c: IMMEDIATE:  key = 12   value = 00609e
>         0430: IMMEDIATE:  key = 13   value = 010483
>         0434: IMMEDIATE:  key = 38   value = 00609e
>         0438: IMMEDIATE:  key = 39   value = 0104d8
>         043c: CSR OFFSET: key = 14   value = 00c000
>         0440: IMMEDIATE:  key = 3a   value = 000a08
>         0444: IMMEDIATE:  key = 14   value = 4e0000
>         0448: IMMEDIATE:  key = 17   value = 008034
>         044c: LEAF:       key = 01   offset = 0000047c
>             047c: len = 000a  (40 bytes)
>             0480: data = 00000000  ....
>             0484: data = 0000ce3c  ...<
>             0488: data = 31333934  1394
>             048c: data = 20555342   USB
>             0490: data = 20434f4d   COM
>             0494: data = 424f0a00  BO..
>             0498: data = 00000000  ....
>             049c: data = 00000000  ....
>             04a0: data = 00000000  ....
>             04a4: data = 00000000  ....

Looks good to me.

You should receive a write request to FFFF F000 C000 eventually, which
is your management agent register.  After that the target should attempt
to read an ORB at the address which was given in that write request.
Then the target should do a write request to the Windows box, carrying
login status.
-- 
Stefan Richter
-=====-==--- ---= =-==-
http://arcgraph.de/sr/



