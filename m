Message-ID: <4E1A161D.1050304@ladisch.de>
Date: Sun, 10 Jul 2011 23:14:05 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: kernel Panic with 1394 ohci driver
References: <20110604002938.78c85881@stein>
	<20110604010625.1a37638e@stein>	<4DEA697A.1090104@bourrigaud.info>
	<20110612145303.2099aa81@stein>	<4DF4FF4F.4020607@bourrigaud.info>
	<20110612210111.3e979131@stein>	<4DF528CF.50407@bourrigaud.info>
	<20110709235410.08004e5d@stein>
In-Reply-To: <20110709235410.08004e5d@stein>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Joel bourrigaud <joel@bourrigaud.info>, =?UTF-8?B?QmrDuHJuIEZvcmJvcmQ=?= <bforbord@broadpark.no>, linux1394-devel@lists.sf.net

Stefan=20Richter=20wrote:
=20>=20I=20now=20got=20a=20Pinnacle=20MovieBoard=2012=20myself.=20=20When=
=20I=20load=20firewire-ohci=20and
=20>=20connect=20a=20device,=20a=20storm=20of=20interrupt=20messages=20floo=
ds=20the=20kernel=20log=20and
=20>=20the=20machine=20becomes=20unresponsive.=20=20The=20messages=20mostly=
=20contain=20of
=20>=20repetitions=20of=20the=20following:
=20>
=20>=20firewire_ohci:=20Register=20access=20failure=20-=20please=20notify=
=20linux1394-devel@lists.sf.net
=20>=20firewire_ohci:=20DMA=20context=20...=20has=20stopped,=20error=20code=
:=20ack_tardy

That=20controller's=20datasheet=20says=20that=20ack_tardy=20is=20an=20exten=
sion=20that
indicates=20that=20"a=20packet=20was=20received=20while=20the=20sytem=20pow=
er=20was=20off".

Section=207.4.4=20says=20that=20the=20driver=20initialization=20must=20clea=
r=20the=20PME
enable=20bit=20and=20acknowledge=20any=20PME=20that=20happened=20before.=20=
=20I'd=20guess=20this
interrupt=20storm=20happens=20because=20the=20PME=20status=20is=20never=20c=
leared.

Apparently,=20PME=20is=20enabled=20by=20default.=20=20Stefan,=20Joel,=20Bj=
=C3=B8rn,=20please=20show
the=20output=20of=20"lspci=20-vv"=20for=20this=20device.

=20>=20I=20will=20submit=20a=20preliminary=20patch=20which=20simply=20preve=
nts
=20>=20firewire-ohci=20from=20attaching=20itself=20to=20Pinnacle=20cards.

Please=20check=20for=20the=20original=20PCI=20ID=20too=20(10cf:200c).


Regards,
Clemens

