Message-ID: <436BADE7.4070900@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: FWmem device
References: <1130793413.5990.3.camel@localhost.localdomain>	 <43669CF8.6000000@s5r6.in-berlin.de>	 <1130800377.6513.7.camel@localhost.localdomain>	 <4367E55A.4050605@s5r6.in-berlin.de> <1130888270.6745.4.camel@localhost.localdomain>
In-Reply-To: <1130888270.6745.4.camel@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov  4 10:54:16 2005
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: d-fence@swing.be

Christophe Monniez wrote:
> Le mardi 01 novembre 2005 =E0 22:59 +0100, Stefan Richter a =E9crit :
>>http://www.intel.com/technology/1394/download/ohci_11.pdf
>=20
> Thanks for the link but I'm not a good enough programmer.
> I'm searching someone who is able to do it, that's why I asked on this
> list ... or a ton of help if I decide to do it myself.

BTW, I referred to the OHCI spec just because it shows how the link chip=20
at the remote node (the one you want to peek into) has to be set up so=20
that there is no software required on the remote node during the actual=20
peeking and poking. The software on the local node, be it a kernel=20
driver or a libraw1394 client, would work with any kind of local link chip.

If implemented as a kernel driver, it would simply send requests and=20
receive responses through the ieee1394 base driver. Implementing the=20
block device interface would be the much harder part. "Linux Device=20
Drivers" 3rd ed. has a chapter on block drivers.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-=3D =3D-=3D=3D --=3D--
http://arcgraph.de/sr/



