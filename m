Content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: RE: Implementing a SBP2 device on Linux
Date: Tue, 22 Jan 2008 15:58:11 -0500
Message-ID: <C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F94@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>
In-Reply-To: <C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8E@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>
References: <C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8A@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>	<478F8AA0.4070607@s5r6.in-berlin.de>
	<C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8D@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>
	<4790A1A3.3060900@s5r6.in-berlin.de>
	<4790A441.7050401@s5r6.in-berlin.de>
	<C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8E@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>
From: "John Bowen" <jbowen@BlackbirdTech.com>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: John Bowen <jbowen@BlackbirdTech.com>, stefanr@s5r6.in-berlin.de
Cc: linux1394-devel@lists.sourceforge.net

I've been playing with Endpoint for the better part of two days now and hav=
e not been successful getting it to work under XP.  I've rebuilt the Config=
uration ROM piece by piece to make a generic ROM which is properly scanned =
by csr_dump (see below).  I get the same behavior with this new ROM as that=
 provided in the Endpoint ROM.  In short, it works beautifully under Linux,=
 but Windows XP will not start the SBP2 driver (see event log entry below).

Event Type:	Error
Event Source:	sbp2port
Event Category:	None
Event ID:	9
Date:		1/22/2008
Time:		3:42:47 PM
User:		N/A
Computer:	XXXXXXXXX
Description:
The device, , did not respond within the timeout period.

For more information, see Help and Support Center at http://go.microsoft.co=
m/fwlink/events.asp.
Data:
0000: 0f 00 20 00 01 00 7a 00   .. ...z.
0008: 00 00 00 00 09 00 04 c0   .......=C0
0010: 00 00 00 00 02 01 00 00   ........
0018: 00 00 00 00 00 00 00 00   ........
0020: 00 00 00 00 00 00 00 00   ........
0028: ff ff ff ff ff ff ff ff   =FF=FF=FF=FF=FF=FF=FF=FF
0030: ff c1 00 00 05 7b 7c 74   =FF=C1...{|t
0038: 8a 80 00 11 1a 08 06 00   SEUR......
0040: 11 00 00 00 00 00 00 00   ........

Output of csr_dump:

Node 0xffc0

IRMC =3D 0    CMC =3D 0    ISC =3D 0    BMC =3D 0    PMC =3D 0
CYC_CLK_ACC =3D 255
MAX_REC =3D 5 (64 bytes)    MAX_ROM =3D 0 (4 bytes)
GENERATION =3D 0    LINK_SPD =3D 2 (S400)
EUI =3D 0001a395000208fe (Vendor =3D 0001a3)

0414: ROOT DIRECTORY:          offset =3D 00000414
    0414: len =3D 0004
    0418: IMMEDIATE:  key =3D 03   value =3D 0001a3
    041c: LEAF:       key =3D 01   offset =3D 00000450
        0450: len =3D 0009  (36 bytes)
        0454: data =3D 00000000  ....
        0458: data =3D 00000000  ....
        045c: data =3D 47656e65  Gene
        0460: data =3D 72696300  ric.
        0464: data =3D 00000000  ....
        0468: data =3D 00000000  ....
        046c: data =3D 00000000  ....
        0470: data =3D 00000000  ....
        0474: data =3D 00000000  ....
    0420: IMMEDIATE:  key =3D 0c   value =3D 0083c0
    0424: DIRECTORY:  key =3D 11   offset =3D 00000428
        0428: len =3D 0009
        042c: IMMEDIATE:  key =3D 12   value =3D 00609e
        0430: IMMEDIATE:  key =3D 13   value =3D 010483
        0434: IMMEDIATE:  key =3D 38   value =3D 00609e
        0438: IMMEDIATE:  key =3D 39   value =3D 0104d8
        043c: CSR OFFSET: key =3D 14   value =3D 00c000
        0440: IMMEDIATE:  key =3D 3a   value =3D 000a08
        0444: IMMEDIATE:  key =3D 14   value =3D 4e0000
        0448: IMMEDIATE:  key =3D 17   value =3D 008034
        044c: LEAF:       key =3D 01   offset =3D 0000047c
            047c: len =3D 000a  (40 bytes)
            0480: data =3D 00000000  ....
            0484: data =3D 0000ce3c  ...<
            0488: data =3D 31333934  1394
            048c: data =3D 20555342   USB
            0490: data =3D 20434f4d   COM
            0494: data =3D 424f0a00  BO..
            0498: data =3D 00000000  ....
            049c: data =3D 00000000  ....
            04a0: data =3D 00000000  ....
            04a4: data =3D 00000000  ....


-----Original Message-----
From: John Bowen=20
Sent: Friday, January 18, 2008 8:38 AM
To: 'stefanr@s5r6.in-berlin.de'
Cc: 'linux1394-devel@lists.sourceforge.net'
Subject: RE: Implementing a SBP2 device on Linux

Stefan,

Thanks for the clarification.  It's confusing based on which end of the lin=
e you are looking from at any point in time.  I'll try to be more careful w=
ith my nomenclature.

I was able to get endpoint to execute, but the disk device is not being pro=
perly exposed to a Windows XP box that's connected to it.

I created a 256M flat file of all zeros that I'm using in the endpoint.conf=
.  The Windows XP box (initiator) sees the SBP2 device, but won't start the=
 driver for it.  In device manager, it shows "UNKNOWN VENDOR AND MODEL IEEE=
 1394 SBP2 Device" under "Disk Drives".  The device status shows "This devi=
ce cannot start. (Code 10)".  This is preventing Disk Administrator from se=
eing the drive, so I can't partition it.

However, I plugged the target into a Linux-based initiator with raw1394 and=
 sbp2 on it and gparted successfully found the new device and allowed me to=
 partition and format the target without any hassle.  After creating the pa=
rtition (whole disk) and formatting it, I plugged the target back into the =
XP based initiator and it's still the same problem.  It doesn't seem to lik=
e the vendor and model in the configuration rom.



