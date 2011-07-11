Date: Mon, 11 Jul 2011 15:57:33 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: kernel Panic with 1394 ohci driver
Message-ID: <20110711155733.4c351590@stein>
In-Reply-To: <4E1A95E0.2070402@ladisch.de>
References: <20110604002938.78c85881@stein> <20110604010625.1a37638e@stein>
	<4DEA697A.1090104@bourrigaud.info> <20110612145303.2099aa81@stein>
	<4DF4FF4F.4020607@bourrigaud.info> <20110612210111.3e979131@stein>
	<4DF528CF.50407@bourrigaud.info> <20110709235410.08004e5d@stein>
	<4E1A161D.1050304@ladisch.de> <20110711010202.32011719@stein>
	<4E1A95E0.2070402@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sf.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Joel bourrigaud <joel@bourrigaud.info>, =?UTF-8?B?QmrDuHJuIEZvcmJvcmQ=?= <bforbord@broadpark.no>, linux1394-devel@lists.sf.net

On Jul 11 Clemens Ladisch wrote:
> It looks as if the device (thinks that it) loses its
> power for some unknown reason.
[...]
> > > Apparently, PME is enabled by default.  Stefan, Joel, Bj=C3=B8rn, ple=
ase show
> > > the output of "lspci -vv" for this device.
> >=20
> >         Capabilities: [44] Power Management version 2
> >                 Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=3D0mA PME(D0-,D1=
+,D2+,D3hot+,D3cold-)
> >                 Status: D0 NoSoftRst- PME-Enable- DSel=3D0 DScale=3D0 P=
ME-
>=20
> So much for that theory ...
>=20
> But the datasheet says the MB86613 has PM version 1 and doesn't have D1,
> so it looks as if Pinnacle has implemented its own PM stuff.

Thanks for shedding some more light on this.  (The PCI side of this all is
alien to me. Need to get myself a spec or book or something eventually.)
So I sent a pull request for the first Movieboard-Patch only.  At this
point I'd rather wait for a possibly unlucky owner of an original MB86613
to migrate to current firewire-ohci before enconding some precautionary
guesswork in the driver.

As for the way forward, I think I should try something with the
reg-access-fail check moved out of the IRQ handler into all call sites
that access SClk domain registers.

The proprietary(?) analogue video capture part of this device sits on the
same IRQ line; I hope it doesn't send interrupts even though not being
bound to a driver.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D=3D -=3D=3D=3D -=3D-=3D=3D
http://arcgraph.de/sr/

