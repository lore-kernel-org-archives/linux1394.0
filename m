Date: Fri, 22 May 2020 19:35:49 +0200
From: Oscar Carter <oscar.carter@gmx.com>
Subject: Re: [PATCH 0/2] firewire: obsolete cast of function callback toward
 CFI
Message-ID: <20200522173549.GA3059@ubuntu>
References: <20200520064726.31838-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20200520064726.31838-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>, keescook@chromium.org, mchehab@kernel.org, clemens@ladisch.de, tiwai@suse.de, perex@perex.cz
Cc: Oscar Carter <oscar.carter@gmx.com>, kernel-hardening@lists.openwall.com, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, levonshe@gmail.com, alsa-devel@alsa-project.org, stefanr@s5r6.in-berlin.de

Hi,

On=20Wed,=20May=2020,=202020=20at=2003:47:24PM=20+0900,=20Takashi=20Sakamot=
o=20wrote:
>=20Hi,
>
>=20Oscar=20Carter=20works=20for=20Control=20Flow=20Integrity=20build.=20An=
y=20cast
>=20of=20function=20callback=20is=20inconvenient=20for=20the=20work.=20Unfo=
rtunately,
>=20current=20code=20of=20firewire-core=20driver=20includes=20the=20cast[1]=
=20and=20Oscar
>=20posted=20some=20patches=20to=20remove=20it[2].=20The=20patch=20is=20its=
elf=20good.=20However,
>=20it=20includes=20changes=20existent=20kernel=20API=20and=20all=20of=20dr=
ivers=20as=20user
>=20of=20the=20API=20get=20affects=20from=20the=20change.
>
>=20This=20patchset=20is=20an=20alternative=20idea=20to=20add=20a=20new=20k=
ernel=20API=20specific
>=20for=20multichannel=20isoc=20context.=20The=20existent=20kernel=20API=20=
and=20drivers=20is
>=20left=20as=20is.
>
>=20Practically,=20no=20in-kernel=20drivers=20use=20the=20additional=20API.=
=20Although=20the
>=20API=20is=20exported=20in=20the=20patchset,=20it's=20better=20to=20discu=
ss=20about=20unexporting
>=20the=20API.
>
>=20[1]=20https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.gi=
t/tree/drivers/firewire/core-cdev.c#n985
>=20[2]=20https://lore.kernel.org/lkml/20200519173425.4724-1-oscar.carter@g=
mx.com/
>
>=20Regards
>
>=20Takashi=20Sakamoto=20(2):
>=20=20=20firewire-core:=20add=20kernel=20API=20to=20construct=20multichann=
el=20isoc=20context
>=20=20=20firewire-core:=20obsolete=20cast=20of=20function=20callback
>
>=20=20drivers/firewire/core-cdev.c=20|=2044=20+++++++++++++++++++---------=
--------
>=20=20drivers/firewire/core-iso.c=20=20|=2017=20++++++++++++++
>=20=20include/linux/firewire.h=20=20=20=20=20|=20=203=20+++
>=20=203=20files=20changed,=2043=20insertions(+),=2021=20deletions(-)
>
>=20--
>=202.25.1
>
Thanks=20for=20your=20work=20and=20new=20proposal.=20I've=20done=20a=20test=
=20build=20an=20it=20cleans=20the
-Wcast-function-type=20warning=20without=20the=20need=20to=20change=20the=
=20current=20API.=20So,=20it
looks=20good=20to=20me.

Thanks,
Oscar=20Carter



