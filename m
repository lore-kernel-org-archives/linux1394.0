Message-Id: <200303231824.h2NIO8dk005164@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: creative zen firewire driver
In-Reply-To: <20030323080022.69246.qmail@web21512.mail.yahoo.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 23 10:25:15 2003
Content-Type: TEXT/plain; charset="iso-8859-7"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: nikos_kalogridis@yahoo.gr
Cc: linux1394-devel@lists.sourceforge.net

On 23 Mar, =CD=E9=EA=FC=EB=E1=EF=F2 =CA=E1=EB=EF=E3=F1=DF=E4=E7=F2 wrote:
> Is there any kind of handshake which all sbp2 conforming devices do?

They should have a unit directory in the config rom with software
specifier ID 0x00609e and software version 0x010483. If the Zen
reports other values, you could hack SBP2_UNIT_SPEC_ID_ENTRY and
SBP2_SW_VERSION_ENTRY in sbp2.h to force association of the sbp2
driver with this unit, but I don't think it is a SBP-2 device if
it lacks these entries.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D--=3D=3D --=3D=3D =3D-=3D=3D=3D
http://arcgraph.de/sr/




