Message-ID: <4325AFB9.1090304@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: eth1394 and sbp2 maintainers
References: <43232875.4040702@s5r6.in-berlin.de> <20050911215504.17bc09a6.rdunlap@xenotime.net> <20050912074758.GB3863@ime.usp.br> <43255ABF.8080500@citd.de>
In-Reply-To: <43255ABF.8080500@citd.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep 12 09:41:10 2005
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net
Cc: Matthias Schniedermeyer <ms@citd.de>, =?ISO-8859-1?Q?Rog=E9rio_Brit?= =?ISO-8859-1?Q?o?= <rbrito@ime.usp.br>, "Randy.Dunlap" <rdunlap@xenotime.net>

Matthias Schniedermeyer wrote:
> Rog=E9rio Brito wrote:
>>Let me add my voice to the choir here. I agree with Randy when he says
>>that Stefan does a superb job supporting firewire with Linux.
>=20
> Then let me be the voice telling about the flip-side.

...or me, for that matter. :-) Firstly, maintenance is a different job=20
than answering questions on linux1394-user or posting a few patches.

> I've used Firewire with SBP2-driver for nearly 4 years and most of the
> time there was one problem or another (beginning from not-SMP-safe to
> "plainly not working" for nearly a year, where i had to downpatch
> Firewire (The nodemanager "desaster") for a very long time)

Sbp2 has been working very well under many Linux 2.4 releases. But there=20
were some severe regressions under Linux 2.6.

> When the last problem crept up (sbp2-module couldn't be unloaded if only
> a none-HDD-device was connected) i was so feed up with the continuous
> hassle that i completly replaced my firewire hardware with USB2 Hardware.

This very old problem of Linux 2.6 was recently fixed. But the fix is=20
not yet available in any released kernel.

> With USB pluging/unplugging works flawlessly (couldn't say that for 4
> years Firewire). Operating several devices concurrently works flawlessly
> (I was lucky when my 2 devices worked concurrently with Firewire. Most
> of the time only 1 device couldn't be connected without risking
> desaster), in constrast i've had 10 HDDs running concurrently connected
> via USB2 without a problem!

The hotunplug bugs made usage of multiple devices difficult or even=20
impossible, and they prevented implementation of some enhancements for=20
usage of multiple devices on the same bus. Fortunately these bugs are=20
out of the way now.

But besides that, there are still big issues with SCSI command aborts=20
especially with soft RAID over sbp2 and with some firmwares, notably=20
those with firmware-"R"AID-0. There is no prognosis yet if and when=20
these more elusive problems will be sorted out.

> I know that i may have skipped the time where USB hasn't been mature to
> the time where USB was mature, but it got there. So forgive me when i'm
> too negative about firewire and too positive about USB.

On the other hand, there have also been positive reports about usage of=20
multiple SBP-2 devices. (I have several too, though mostly quality=20
brands...) But you are absolutely right that sbp2 has not been reliable=20
for a long time, and still isn't quite there.

> To say it short:
> - Firewire and especially SBP2 haven't been very mature in my 4 YEARS(!)
> using it.
> - As far as i see the userbase just isn't big enough to make it mature.

Yes, there is a smaller user base than for usb-storage. Combine this=20
with the complexities of IEEE 1394 and SCSI and of their respective=20
Linux implementations, plus near absence of any commercial interest in=20
SBP-2 support for Linux. All this contributes to lack of manpower in=20
development and lack of maintenance routine, IMO.

> Taking aside some niche usages, i guess firewire WILL DIE because of USB
> sooner then later. For me firewire died 6 month ago. Rest in peace.

FireWire won't die because of USB. There are fields of applications=20
which FireWire and USB do not share. Sure, FireWire for _storage_=20
applications will definitively lose more of its already weak market=20
share to USB (cheap and slow) and to external SATA (cheap and fast). But=20
FireWire won't vanish from storage applications completely, thanks to a=20
few unique features like multiple initiator capability, the ability to=20
power even 5.25" drives by bus power, or choice of special-purpose cable=20
or fiber media.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-=3D =3D--=3D -=3D=3D--
http://arcgraph.de/sr/



