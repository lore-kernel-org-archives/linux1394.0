Message-ID: <4B41F92B.5020904@s5r6.in-berlin.de>
Date: Mon, 04 Jan 2010 15:20:27 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 14981] Kernel 2.6.32 defeats external FireWire disk power
	management
References: <bug-14981-4803@http.bugzilla.kernel.org/>
	<201001041356.o04DumRS018525@demeter.kernel.org>
In-Reply-To: <201001041356.o04DumRS018525@demeter.kernel.org>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bugzilla-daemon@bugzilla.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

(Quoting in full for linux1394-devel)

bugzilla-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=3D14981
>=20
>=20
> --- Comment #3 from Timothy Miller <theosib@gmail.com>  2010-01-04 13:56=
:45 ---
> Thanks for the reply.  I will try the older driver stack as you requested=
.=20=20
>=20
> BTW, while it's true that MacOS likes to be aggressive about power manage=
ment,

I guess OS X sends START STOP UNIT commands to stop the motor after idle
periods.  Anyhow, it stops one of my FireWire/USB disks which never
stops on Linux (FireWire/USB) or Windows 2000 (USB).

> short of knowing some protocol special to the chipset that WD uses, there=
 is no
> way to affect the timeout interval or instruct the drive to power down
> immediately.  I get the impression that people are bothered by the fact t=
hat
> this drive doesn't expose these interfaces and that you have to rely on t=
he
> drive's firmware to do the right thing.  For instance, some people might =
like a
> shorter interval.  (There are some Windows tools for SOME WD enclosures t=
hat
> can adjust the timeout.)  So while there are lots of things we can do to
> _prevent_ spindown, there is no open interface we can use to FORCE it to =
spin
> down.  Either that, or lots of web pages I read are wrong (yes, I believe
> everything I read on the interwebs).

Indeed; auto-spin-down in disk enclosures=B9 which implement this can only
be configured by overwriting firmware parameters, which (if at all) is
only possible with detailed knowledge of the firmware.

=B9) FireWire, probably USB too, except if ATA pass-through is implemented
thus that the drive itself can be directly configured like an IDE disk.
I am not aware of FireWire-to-IDE or FireWire-to-SATA bridges which
implement ATA pass-through.

> I'm sure it's entirely possible that we've hit some kind of bug in the fi=
rmware
> that rears its head in FireWire mode.  Why it doesn't happen with MacOS or
> Windows is a mystery we might want to solve.  (WD MyBooks are fairly popu=
lar,
> and we wouldn't its users to find that Linux falls behind the other OS's.=
)  One

Alas there is a range of MyBook models and firmware revisions.  We can
support firmware quirks only to the extent that those who own MyBooks
can find experimentally, unless we approach WD directly and get a good
contact at them.

> ordering of legal ops is fine; another set puts the drive in a funny stat=
e.=20
> It's interesting that this doesn't become a problem until the volume is
> mounted.
>=20
> If we can't solve this, I'll just use the drive in USB mode.

Another possible workaround is the scsi-idle script or a similar
daemon-like solution which is based on polling the device stats from
procfs or sysfs and sending a START STOP UNIT command if an idle period
was detected.  Effectively, this implements what is presumably built in
into OS X.

> It's faster in
> FireWire mode, but I'm just going to use it for backups that happen at li=
ke
> 4AM.  I just thought we might want to poke and prod at this a bit to see =
if we
> can solve it for everyone.
>=20
> Sorry for the ramble.  :)

BTW, I tested one of the disks of which I was sure that it spun down
itself in the past (TI StorageLynx based MomoBay CX-1) on Gentoo with
current HAL daemon, LXDE desktop, and KDE 4.3.3's Dolphin file manager
running in an LXDE session (disk mounted via Dolphin, keeping a tab with
this disk open in Dolphin all the time) on Linux 2.6.32.2.  This still
works like it always did, i.e. spins down the disk.

Please remember to check with firewire-ohci's debug logging turned on to
investigate whether there is FireWire traffic when the disk is supposed
to be idle.  (That's more reliable than having to watch the enclosure's
activity LED all the time.)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- ---=3D --=3D--
http://arcgraph.de/sr/



