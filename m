Message-ID: <47504007.20208@redhat.com>
Date: Fri, 30 Nov 2007 11:53:27 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
References: <473B8193.4020503@redhat.com>
	<4749825E.6070402@s5r6.in-berlin.de>	<474EE469.2060804@redhat.com>
	<474F2129.8070900@s5r6.in-berlin.de> <47502CDE.9020704@redhat.com>
In-Reply-To: <47502CDE.9020704@redhat.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enig5B3F7D292FDDB38F451403AF"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig5B3F7D292FDDB38F451403AF
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

Jarod Wilson wrote:
> Well, its looking great when things actually happen in the right
> order... Everything works perfectly on two different Ti chipset
> controllers (ohci 1.1, but forced into using packet-per-buffer).
> Everything works *almost* perfectly with the Agere FW323 (ohci 1.0)
> chipset in a mac mini (dvgrab regularly reports one dropped frame right
> at the start of capture, but the resulting captures look flawless).
>=20
> Then there are the two boxes I've got with Via chipsets that report as
> ohci 1.0. One is the previously mentioned Via EPIA M10k's onboard
> controller, a Via VT6307S, the other is the onboard controller on an
> nForce3 Shuttle cube model FN85 motherboard, a Via VT6307. Oh fun, these
> things seem to have been problematic in the past with the old stack too
> (still sifting through threads looking for anything possibly relevant to
> what I'm seeing now), and then there's this chipset's ability to
> apparently be forced to either ohci 1.0 or 1.1 selectively...
>=20
> http://kerneltrap.org/mailarchive/linux-kernel/2007/10/16/345042
>=20
> Anyhow, on these boxes, I'm running into a problem that *looks* like its
> an issue of scheduling -- more often than not, all of the queued
> descriptors have been processed before I'm able to queue anymore
> descriptors, so the context program thinks everything is done (its
> processed an INPUT_LAST descriptor w/a zero Z value), while dvgrab is
> waiting for more data.
>=20
> Occasionally, these boxes do successfully capture a few seconds of
> flawless video (i.e., dvgrab -d 2 finishes just fine), but more often
> than not, dvgrab just stalls. If I ctrl-C dvgrab, it exits cleanly, but
> usually reporting only 1 or 2 frames captured. Results on these boxes
> are slightly better with test-dv from libiec61883 (it captures more
> frames before hanging), but it usually ultimately stalls out in an
> identical fashion (the context program finishes before we can queue up
> more descriptors).
>=20
> Also note that both of these Via-chipset-equipped boxes *did*
> successfully capture (artifact-laden) video w/o ever exhibiting this
> stalling behavior using the first edition ohci 1.0 IR support patch. Ugh.

Okay, some further testing results... I threw four different controllers
into the same box and tested 'em out, one by one.

The cards:

- Agere FW323 (rev 06), PCI, OHCI 1.0
- NEC uPD72874 (rev 01), PCI, OHCI 1.1
- Ti XIO2200(A) (rev 01), PCIe, OHCI 1.1
- Via VT6306 (rev 46), PCI, OHCI 1.0

I forced both of the 1.1 cards into using packet-per-buffer instead of
dual-buffer and the 1.0 cards obviously used packet-per-buffer as well.
All four cards produced absolutely flawless captures (dvgrab -d 10) with
no video artifacts, no audio pops, no buffer underrun warnings, etc.
Check out the test caps here:

http://people.redhat.com/jwilson/misc/captures/

I'm pretty well convinced this code is good to go, save the need to
figure out what the quirk is w/the Via VT6307 chips that make 'em not
work, and coming up with a work-around. Patch forthcoming...

--=20
Jarod Wilson
jwilson@redhat.com



--------------enig5B3F7D292FDDB38F451403AF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (GNU/Linux)
Comment: Using GnuPG with Fedora - http://enigmail.mozdev.org

iD8DBQFHUEALtO+bni+75QMRAjjrAJ9s5r9F7+ChZGNnYiQtmNfUza0iLgCgyQtc
ZyUy4RdMIyzTpwwa7sCDSR8=
=keP7
-----END PGP SIGNATURE-----

--------------enig5B3F7D292FDDB38F451403AF--



