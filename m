Message-ID: <4501F135.7090101@s5r6.in-berlin.de>
Date: Sat, 09 Sep 2006 00:39:49 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ohci1394: steps to implement suspend/resume
References: <20060627200745.771284000@localhost>
	<20060627201539.350588000@localhost>
	<44A1AC3D.6080801@s5r6.in-berlin.de>
	<Pine.LNX.4.64.0608250010080.29016@jbgna.fhfr.qr>
	<44FEDBA2.80806@s5r6.in-berlin.de>
	<Pine.LNX.4.64.0609061801330.32750@ffii.org>
In-Reply-To: <Pine.LNX.4.64.0609061801330.32750@ffii.org>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bernhard Kaindl <bk@fsfe.org>
Cc: linux1394-devel@lists.sourceforge.net

Bernhard Kaindl wrote on  2006-09-07:
[...]
>>> Using that principle, a supend cycle may look (ideally) just like
>>> a very long bus reset cycle to the higher layers.
[...]
> My first patch seems to have this effect for async requests already:
> When running dvgrab while hibernating, after resume, dvgrab shows me
> 3 bus reset handler messages and the camcorder control interface works,
> so for this part of the application, it just looks like a succession
> of bus resets.
>=20
> But dvgrab does not get DV data after the resume, it looks like as if
> the camera would not send the DV data. To make these ISO receive work
> again, I have to unload and reaload the ohci1394 module after resume,
> so as I expected, for ISO transmit/receive to work after resume,
> more needs to be done:

I am by far no expert in isochronous applications, their protocols, and
their real-world implementations. But I think there may be several
reasons for the camera to stop. The most probable seems to be that,
while the PC was absent, no other node assumed the role of a cycle
master. (The cycle master is the node which sends a cycle start packet
every 125=B5s. This packet starts isochronous arbitration, IOW allows
nodes to send isochronous packets during a period of 100=B5s.)

The cycle master /a/ has to by cycle master capable (who'd thought
that), /b/ has to be root node (but only a bus manager or isochronous
resource manager can enforce a proper root node if the current one is
not CMC), /c/ has to be enabled (the BM or IRM is supposed to switch it
on). I suppose many cameras can't do that.

The application-level software at isochronous talkers _could_ resume
streaming once the cycle start packets come back. However there is also
the issue of isochronous resource management. For each isochronous
stream, bandwidth and channel have to be allocated in a cooperative
manner. After each bus reset (and the PC invariably causes at least one
bus reset when it goes into suspended mode), isochronous resources have
to be reallocated. An IRM has to be present for this. Which node is
responsible for reallocation or for stopping a stream if reallocation
failed is protocol dependend.

[...]
> AFAICS, the next step could be to make ISO transmit/receive work
> after resume when the application uses the raw1394 interface which
> is now the preferred interface for all applications dealing with
> camcorders and I think it's the same for industrial IEEE1394 cameras.

Depending on the protocol, it may be necessary or/and acceptable that a
controlling application program restarts the stream at the talker.

[...]
> Maybe someone has a comment on this:
>=20
> The ohci1394 remove and my suspend code has this call:
>=20
>        /* Let all other nodes know to ignore us */
>        ohci_devctl(ohci->host, RESET_BUS, LONG_RESET_NO_FORCE_ROOT);
>=20
> Independent on whether I had this line in use, the following
> appeared:
>=20
> To have dvgrab's AVC controls (async requests, it seems) work
> after resume without having to force a bus reset by hand, I
> added a reset to the end of the resume function:
>=20
> /* force a reset to integrate the controller into the bus again: */
> ohci_devctl(ohci->host, RESET_BUS, SHORT_RESET_FORCE_ROOT);
> hpsb_bus_reset(ohci->host);
>=20
> I tried FORCE_ROOT because I was just guessing.
>=20
> Simply calling "hpsb_bus_reset(ohci->host)" without setting
> the SHORT_RESET_FORCE_ROOT option didn't help, and using
> SHORT_RESET_FORCE_ROOT was my first try after reading these
> comments in drivers/ieee1394/hosts.h:
>=20
> enum reset_types {
>         /* 166 microsecond reset -- only type of reset available on
>            non-1394a capable controllers */
>         LONG_RESET,
>=20
>         /* Short (arbitrated) reset -- only available on 1394a capable
>            controllers */
>         SHORT_RESET,
>=20
>         /* Variants that set force_root before issueing the bus reset */
>         LONG_RESET_FORCE_ROOT, SHORT_RESET_FORCE_ROOT,
>=20
>         /* Variants that clear force_root before issueing the bus reset */
>         LONG_RESET_NO_FORCE_ROOT, SHORT_RESET_NO_FORCE_ROOT
> };
>=20
> Since the 1394 OHCI spec requires 1394a to be implemented, using
> a Short (arbitrated) reset seems to be the way to go, but I am
> missing some information on what FORCE_ROOT and NO_NORCE_ROOT mean.

These variants influent whether the so-called root holdoff bit (RHB) in
the local PHY is set, cleared, or left as it is. If the RHB is set in a
PHY, the PHY uses a different timing during the so-called tree ID phase
of the bus. During that phase, neighboring PHYs negotiate who is parent
and who is child. The end result is a tree, with the parent of all
parents being the root node (the node with the highest PHY ID).

This topology is negotiated in a somewhat random manner --- except if
one of the PHYs has the RHB set. This PHY tries to be the parent to all
its neighbors. There are basically two practical reasons to force one
node to become root node: To switch to a cycle master capable root node,
or to select a node with more IRM features to become IRM over another
node with less IRM features. (The IRM capable node with highest PHY ID
is IRM, so the choice of a root node influences which node becomes IRM.)

A direct conclusion is that we cannot freely use the FORCE_ROOT variants
of bus resets. (Actually we also shouldn't send bus resets except for a
limited set of reasons.) The only code which should select the root node
is the existing IRM code in the ieee1394 driver's nodemgr.

Ideally, the topmost quote in this mail should also hold true for the
dealings with the cycle master and IRM: After resume, the nodemgr's IRM
functions should do all necessary steps to reestablish cycle master and
IRM automatically.

I will look at the details of your patch and at the bus reset issue as
soon as spare time allows.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D- =3D--=3D -=3D--=3D
http://arcgraph.de/sr/



