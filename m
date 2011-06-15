Date: Thu, 16 Jun 2011 00:32:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: usb to firewire converter adapter
Message-ID: <20110616003252.384eec9a@stein>
In-Reply-To: <201106152318.48806.arnold@arnoldarts.de>
References: <49842D102F377D4683C69A8B6679C564A1EA@GDRS-EXCHANGE10.gdrs.com>
	<201106152318.48806.arnold@arnoldarts.de>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: jconnor@gdrs.com
Cc: linux1394-devel@lists.sourceforge.net

On Jun 15 Arnold Krille wrote:
> On Wednesday 15 June 2011 22:40:29 jconnor@gdrs.com wrote:
> > I have a usb to firewire adapter.  Should I be able to plug in a fire w=
ire
> > hard disk to my linux box and have it show up?
>=20
> Please take a _good_ look at that converter before attempting this! If it=
=20
> isn't a device with a volume of more then 5cm=C2=B3 filled with electroni=
cs and is=20
> cheaper then 20=E2=82=AC (or came "for free" with your camera), chances a=
re high that=20
> it will not work and possibly destroy your firewire or usb or even both.
>=20
> There are some cameras who use the same connector for both firewire and u=
sb and=20
> decide on the electrical level which one to use. Using such a cable for a=
=20
> normal firewire-hdd-enclosure will not work.
>=20
> If you are concerned for the speed, take the hdd out of its enclosure and=
=20
> connect it directly via (s)sata, it will be much faster then both fw400 a=
nd=20
> usb2.

What Arnold said.

Plus, there are some DV capture boxes into which you can plug a DV
camcorder (or any other DV source) with a FireWire cable, the box receives
the video, and sends it to a PC via USB.  But DV (and perhaps a little bit
of AV/C camcorder controls) is the only protocol that these devices
support.  Furthermore, I don't know if Linux drivers exist for this device
class.

Converters from SBP-2 ( =3D SCSI over IEEE 1394) to USB mass storage
however do not exist.  They would amount to an embedded computer with CPU,
RAM, USB link and PHY, 1394 link and PHY, and firmware --- and
would be slower than either an ATA to 1394 or ATA to USB bridge.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D=3D -=3D=3D- =3D----
http://arcgraph.de/sr/



