Date: Mon, 5 Dec 2011 23:04:09 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: 28079.198652] firewire_ohci : Register Access failure - please
	notify linux1394-devel@lists.sf.net
Message-ID: <20111205230409.5a011609@stein>
In-Reply-To: <4EDD1354.5080104@yahoo.fr>
References: <4E9C8025.6090509@yahoo.fr> <20111205145743.58ac0b78@stein>
	<4EDD1354.5080104@yahoo.fr>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sf.net>
To: Vianney <vidac2000@yahoo.fr>
Cc: linux1394-devel@lists.sf.net

On Dec 05 Vianney wrote:
> Le 05/12/2011 11:57, Stefan Richter a =C3=A9crit :
> > What do the following commands show?
> > # uname -a
> > # lspci -nn | grep 1394
> >
> > And does the "Register Access failure" happen just once at wake-up, or
> > several times per wake-up?
> >
> > To avoid the wake-up problem until the driver was fixed, you can specify
> > the firewire-ohci driver to be unloaded before hibernation --- or never=
 to
> > be loaded at boot-up in the first place.  How to configure this somewhat
> > depends on your particular distribution.  Which one do you use?
>=20
> Hi, thank you for your response and interest in this.
>=20
> # uname -a
> Linux vianney-laptop 3.0.0-13-generic #22-Ubuntu SMP Wed Nov 2 13:27:26=20
> UTC 2011 x86_64 x86_64 x86_64 GNU/Linux
>=20
> # lspci -nn | grep 1394
> 0b:00.0 FireWire (IEEE 1394) [0c00]: O2 Micro, Inc. Device [1217:13f7]=20
> (rev 05)
>=20
> The =C2=AB Register Access failure =C2=BB happens once at every wake-up b=
ut=20
> sometimes the wake-up still happens, sometimes, it freezes.

Recently, there have been several reports about closely related problems
with this combined 1394 + SDHC controller coming in, e.g.:
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/801719
(neither IEEE 1394 devices nor SD cards detected; this is mostly fixed with
latest kernels), or
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/881688
(IEEE 1394 devices not detected after a suspend--resume cycle).

Your problem --- restore after hibernation gets stuck sometimes even if
you actually have not even an IEEE 1394 device attached, right? --- is
more severe but has quite likely the same underlying cause as bug 881688
(controller not properly initialized during restore).

> I'm using ubuntu and I am currently in 11.10 but it already happened=20
> with 11.4 (others I don't know).

I am not an Ubuntu user myself, but guessing from random web search
reports, you can prevent firewire-ohci from being loaded during boot-up by
adding it to /etc/modprobe.d/blacklist.conf.

If this alone is insufficient, you may possibly have to update the initrd
image (initial RAM disk, from which several kernel drivers are already
loaded before the final filesystem is present).  If so, here are two
links; by maybe you find better Ubuntu related documentation about it or
somebody else can comment how it's best done:
https://bugs.launchpad.net/ubuntu/+source/kino/+bug/6290/comments/78
http://marc.info/?l=3Dlinux1394-user&m=3D130289059932203

If you want to keep using the driver but want to have it removed from
the kernel each time before the laptop is suspended, then I believe you
have to add something like
SUSPEND_MODULES=3D"firewire-ohci"
to /etc/pm/config.d/unload_module or /etc/pm/config.d/00sleep_module.

> What is this driver ?

It enables the FireWire/ IEEE 1394/ iLink connector (and the OHCI-1394
link layer controller behind it, in case of your laptop the O2 Micro chip).
If you attach any IEEE 1394 device (cameras, audio, video, storage
device, other 1394 equipped PCs, or whatever), additional protocol
drivers or 1394-specific application programs channel their traffic with
those devices trough firewire-ohci.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D=3D =3D=3D-- --=3D-=3D
http://arcgraph.de/sr/

