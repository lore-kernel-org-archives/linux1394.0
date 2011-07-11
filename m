Message-ID: <4E1A95E0.2070402@ladisch.de>
Date: Mon, 11 Jul 2011 08:19:12 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: kernel Panic with 1394 ohci driver
References: <20110604002938.78c85881@stein>	<20110604010625.1a37638e@stein>	<4DEA697A.1090104@bourrigaud.info>	<20110612145303.2099aa81@stein>	<4DF4FF4F.4020607@bourrigaud.info>	<20110612210111.3e979131@stein>	<4DF528CF.50407@bourrigaud.info>	<20110709235410.08004e5d@stein>	<4E1A161D.1050304@ladisch.de>
	<20110711010202.32011719@stein>
In-Reply-To: <20110711010202.32011719@stein>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Joel bourrigaud <joel@bourrigaud.info>, =?UTF-8?B?QmrDuHJuIEZvcmJvcmQ=?= <bforbord@broadpark.no>, linux1394-devel@lists.sf.net

Stefan Richter wrote:
> On Jul 10 Clemens Ladisch wrote:
> > Stefan Richter wrote:
> > > firewire_ohci: Register access failure - please notify linux1394-deve=
l@lists.sf.net
> > > firewire_ohci: DMA context ... has stopped, error code: ack_tardy
> >=20
> > That controller's datasheet says that ack_tardy is an extension that
> > indicates that "a packet was received while the sytem power was off".
>=20
> But why would that happen 47 seconds after bring-up while nothing is
> attached?

Good question.  It looks as if the device (thinks that it) loses its
power for some unknown reason.

> Do you have a link to the datasheet?

Only that "provisional" one.

> > Apparently, PME is enabled by default.  Stefan, Joel, Bj=C3=B8rn, pleas=
e show
> > the output of "lspci -vv" for this device.
>=20
>         Capabilities: [44] Power Management version 2
>                 Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=3D0mA PME(D0-,D1+,=
D2+,D3hot+,D3cold-)
>                 Status: D0 NoSoftRst- PME-Enable- DSel=3D0 DScale=3D0 PME-

So much for that theory ...

But the datasheet says the MB86613 has PM version 1 and doesn't have D1,
so it looks as if Pinnacle has implemented its own PM stuff.


Regards,
Clemens

