Message-ID: <47434DDD.3050807@redhat.com>
Date: Tue, 20 Nov 2007 16:13:01 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
References: <473B8193.4020503@redhat.com> <4743400D.2060508@s5r6.in-berlin.de>
In-Reply-To: <4743400D.2060508@s5r6.in-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enigE57C3E4BBDD967888F88E1A1"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigE57C3E4BBDD967888F88E1A1
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

Stefan Richter wrote:
> Jarod Wilson wrote:
>> This is an initial cut of Isochronous Receive support via OHCI 1.0
>> controllers for the juju FireWire stack.
>=20
> Thanks, this work is highly appreciated and welcome.  Regarding review
> and upstream submission:  Last week I was away, this week I'm ill.  I
> will nevertheless try to review it ASAP in order to submit it to -mm.  I
> will also look for some DV and IIDC hardware to start testing
> isochronous protocols.

Cool, thanks much.

>> While buffer-fill IR mode would seem to be a bit better than
>> packet-per-buffer IR mode for OHCI 1.0 controllers, the approach taken
>> here was to use packet-per-buffer. It turned out to be a bit difficult
>> (if not impossible) with buffer-fill to maintain the same API for both
>> OHCI 1.0 and 1.1, so with this approach, no changes are needed to the
>> juju-enabled userspace to get dv capture working, just this patch.
>=20
> But buffer-fill is used via libraw1394/ raw1394/ ieee1394/ ohci1394
> (a.k.a. rawiso), isn't it?  (I should look into the source instead of
> asking this.)

The drivers/ieee1394 firewire stack defaults to buffer-fill for all IR
cases, so far as I can tell at a glance, and all of them I'm familiar
with interface with the stack via libraw1394 (but I'm far from a subject
matter expert, so I could easily be missing something).

With the juju stack, one must use a patched libraw1394 that provides a
compatible userspace API, but on the kernel side, has thus far always
only done ohci 1.1 dual-buffer IR receive, handling one packet per
descriptor. Packet-per-buffer IR also runs as one packet per descriptor,
which plays no small part in it being easier to implement for ohci 1.0
controllers without any API changes. There is no buffer-fill IR mode
implemented in the juju stack at this time.

>> Of course, I wouldn't yet call it perfect, as my captures (via dvgrab
>> and kino) tend to have a touch more artifacts in them than with a 1.1
>> controller in the same system and I see the occasional packet dropped,
>=20
> I'm totally unfamiliar with DV formats and protocol, hence I have no
> idea what the consequences of dropped packets on the resulting video
> are.

Part of a frame of video and/or chunk of audio winds up with missing
information, which will manifest as either visual corruption of some
sort or an audio blip respectively. Its not so hot (aka basically
unacceptable) for something you want to look professional. :\

> *If* buffer-fill is necessary to solve this and the userspace ABI
> prevents the use of buffer-fill, then an ABI change (or extension) would
> be the right thing to do.

Kristian has been helping me out considerably along the way here, and
he's got a few ideas on how we might further improve things, but we
thought it best to get the code and discussion out in the open as soon
as possible, now that we've got a mostly functional baseline to work from.

> But can't there be shortcuts taken for the
> special(?) case of supporting clients of the old stack's (and
> libra1394's) rawiso interface?
>=20
>> but its still a lot better than nothing, eh?
>=20
> Needless to say, as long as the new stack drops packets on systems where
> the old stack doesn't, or even if there will merely remain a
> considerably higher CPU load than with the old stack, it is not a
> feasible replacement for the old stack.

I'd have to try some captures with the ieee1394 stack while watching top
to tell if the CPU load was considerably higher or not. My xeon box is
somewhere in low single-digit cpu % usage and my EPIA M10k (1GHz via c3)
is less than 30% utilized during capture, which seems reasonable enough
at first glance. I'll also note that the resulting captures from these
two systems are indistinguishable from one another.

> Also, if it takes us too long
> to resolve this, we will eventually be asked what's up with having two
> IEEE 1394 stacks in the kernel for so long, one stagnating and the other
> partially unusable, and both clearly undermaintained.

Very true. However, with Red Hat Enterprise Linux 5 (and presumably
later) adding FireWire support via the juju stack, we (Red Hat) are
committing more resources toward FireWire, myself included, so
hopefully, we can whip it into shape sooner than later...

--=20
Jarod Wilson
jwilson@redhat.com



--------------enigE57C3E4BBDD967888F88E1A1
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (GNU/Linux)
Comment: Using GnuPG with Fedora - http://enigmail.mozdev.org

iD8DBQFHQ03htO+bni+75QMRAmluAJ9h1+If8HBptJ65rKx4H3fLztBghQCfernB
Qn8WaRD5aTI6rILffPk61d0=
=tJ1Z
-----END PGP SIGNATURE-----

--------------enigE57C3E4BBDD967888F88E1A1--



