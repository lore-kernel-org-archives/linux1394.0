Date: Wed, 26 Jun 2013 18:10:13 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: problems with firewire_ohci
Message-ID: <20130626181013.25cd9d1b@stein>
In-Reply-To: <1j4G.2Gls.71xjx58iYAS.1Hohbo@seznam.cz>
References: <1j4G.2Gls.71xjx58iYAS.1Hohbo@seznam.cz>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sf.net>
To: Jan =?UTF-8?B?U3B1cm7DvQ==?= <JSpurny@seznam.cz>
Cc: linux1394-devel@lists.sf.net

On Jun 26 Jan Spurn=C3=BD wrote:
> my notebook is experiencing problems when "waking" from hibernation - it=
=20
> completely freezes, caps lock LED is blinking, on screen there are severa=
l=20
> messages (text mode) about firewire_ohci failure and something with drm.
[...]
> [=C2=A0=C2=A0=C2=A0 1.882546] firewire_ohci: Register access failure - pl=
ease notify linux 1394-devel@lists.sf.net
[...]
> My notebook is dell latitude 5420, i7-2640M CPU,
> linux version: 3.2.0-0.bpo.2-amd64 #1 SMP Sun Jun 3 21:40:57 UTC 2012 x86=
_64
> GNU/Linux
> and I'm using debian 6.0.5

What does "lspci -nn | grep 1394" say about your FireWire controller?
I bet it's an O2Micro device, which the driver doesn't fully support yet,
unfortunately.  (Related open bugs:
https://bugzilla.kernel.org/show_bug.cgi?id=3D43247 describes failure of
Dell laptops with O2Micro combo controller to work with attached 1394
or SD devices, https://bugzilla.kernel.org/show_bug.cgi?id=3D43244
describes failure of an Acer laptop to boot; though the latter bug is
apparently much related to the CardBus part of the particular O2Micro combo
controller.  Failure to resume was reported here and elsehwere a few
times, I think these reports were always about Dell laptops with O2Micro
combo controller.)

As a workaround, simply blacklist firewire-ohci for the time being, i.e.
prevent firewire-ohci from being automatically inserted into the kernel.
I suppose http://wiki.debian.org/KernelModuleBlacklisting contains the
proper recipe for module blacklisting on Debian.

I don't know whether the O2Micro <-> firewire-ohci issue is cause or
effect in your case (if yours is an O2Micro controller too).  These combo
controllers apparently fail not only in their 1394 part.  I suspect their
parts do not work as independently from each other as the kernel is seeing
them.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-=3D -=3D=3D- =3D=3D-=3D-
http://arcgraph.de/sr/

