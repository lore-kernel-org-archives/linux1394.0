Message-ID: <4791083D.2080203@redhat.com>
Date: Fri, 18 Jan 2008 15:12:45 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: current fw-sbp2 stability
References: <478D49F6.6000201@s5r6.in-berlin.de>
In-Reply-To: <478D49F6.6000201@s5r6.in-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enig9C55A486F2CE3E2C0C45C8FD"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig9C55A486F2CE3E2C0C45C8FD
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

Stefan Richter wrote:
> Here is something which I started to write up as a bugzilla comment.
> It then turned out to be more of a meta bug list, hence I post it here
> at the list instead.
>=20
> There are a few reports about kernel oopses or panics with fw-sbp2
> lately.  I didn't notice any of those myself yet, except perhaps during
> driver hacking sessions during which I couldn't be entirely sure if it
> wasn't just me messing something up.  But I haven't systematically
> tested all of my SBP-2 devices lately, so I may have missed something
> during the last updates.
>=20
> I am so far aware of the following troubles with SBP-2 over Juju.

Been meaning to reply for a few days now, just been swamped and still trying
to get up to speed on the storage side of firewire... :)


> Problems I can reproduce in one way or another by mself:
>=20
>   - The two differently quirky devices mentioned in
>     https://bugzilla.redhat.com/show_bug.cgi?id=3D428554#c11 aren't
>     handled better than by other stacks.

Haven't run into any such devices myself yet, but keeping an eye out...


>   - fw-sbp2 can't login to a very old CD-R/W of mine (when I tested
>     last time).

So it sounds like we've traced the root cause of this to a very low managem=
ent
orb timeout value in the fw-sbp2 code -- its only 2 seconds, vs. 20 seconds=
 in
the sbp2 code. Some discussion on it today in the RH bugzilla:

https://bugzilla.redhat.com/show_bug.cgi?id=3D238606

Both stacks should ultimately handle the mgt_ORB_timeout value (if present)=
 in
each device's config rom, but for a short-term fw-sbp2 fix, we could simply
slap an extra zero onto SPB2_ORB_TIMEOUT to give it the same value as the o=
ld
stack.


>   - fw-sbp2 doesn't overcome bus resets as well as sbp2 does.
>     For me, that means a certain danger of connection loss (offlined
>     SCSI device).  For somebody else it means definite connection loss
>     if something got plugged in during I/O,
>     http://bugzilla.kernel.org/show_bug.cgi?id=3D9734
>     Perhaps I can easily reproduce that reporter's conditions, I
>     simply haven't tried yet.

Ew. I think its about time I get a bugzilla.kernel.org account set up and a=
dd
myself to the cc on some of these...


>   - not directly SBP-2 related:  fw-core doesn't handle node updates
>     correctly, https://bugzilla.redhat.com/show_bug.cgi?id=3D243210

Added myself to the cc list.


>   - When an Apple PC boots from a FireWire disk, the OpenFirmware is
>     already logged in but does apparently not log out after it loaded
>     the kernel image.  When then the fw-sbp2 logs in, the target may
>     deny access.  Has been observed with Momobay CX-1; other firmwares
>     are more forgiving.  The old stack is in principle affected too but
>     overcomes it by sheer luck due to different timing or so.  Although
>     I don't boot from FireWire, I can reproduce this trivially by
>     manipulating fw-sbp2 to not log out on module unload.

Want to file a bug somewhere for this one too?


> Problems which I can't reproduce myself yet:
>=20
>   - panic in handle_at_packet,
>     http://bugzilla.kernel.org/show_bug.cgi?id=3D9617
>=20
>   - panic in sbp2_cancel_orbs,
>     https://bugzilla.redhat.com/show_bug.cgi?id=3D428554
>=20
>   - panic in bus reset tasklet context,
>     https://bugzilla.redhat.com/show_bug.cgi?id=3D391701
>=20
>   - unidentified panic when hot-disconnecting the IDE side of a bridge:
>     https://bugzilla.redhat.com/show_bug.cgi?id=3D242254

Hrm, haven't seen any of these either, will get on the cc lists and start
looking them over...


>   - not directly SBP-2 related:  fw-core unable to read the config
>     ROM: https://bugzilla.redhat.com/show_bug.cgi?id=3D238606 (see later
>     comments from Will Woods).  I got a similar report about a FireWire
>     scanner.

I've seen this one a few times, I think its next on my own list of things to
focus on.


> Did I forget anything?
>=20
> It's quite a list after all.  My overall impression of fw-sbp2 is more
> positive though, and I use it more frequently than sbp2 these days.
> What affects my setup most is the bus reset survival problem.

Yeah, quite a list, but we're definitely getting closer! You've covered all
the fw-sbp2 things I've seen thus far, and then some.

--=20
Jarod Wilson
jwilson@redhat.com



--------------enig9C55A486F2CE3E2C0C45C8FD
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (GNU/Linux)
Comment: Using GnuPG with Fedora - http://enigmail.mozdev.org

iD8DBQFHkQg9tO+bni+75QMRAnI2AJ9GL/dHcN8NlqgPnSKOi5EkQEt/5wCghSVC
cB6x/KiCOidRJcyPdOPv7bk=
=zK9u
-----END PGP SIGNATURE-----

--------------enig9C55A486F2CE3E2C0C45C8FD--



