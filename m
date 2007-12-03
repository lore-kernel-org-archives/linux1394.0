Message-ID: <47544C46.4090402@redhat.com>
Date: Mon, 03 Dec 2007 13:34:46 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack), version
	2
References: <47506052.6030400@redhat.com> <4751D4DD.8060205@s5r6.in-berlin.de>
	<47539820.7020606@redhat.com>
In-Reply-To: <47539820.7020606@redhat.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enigDADF108256FA20580AFC5FB1"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigDADF108256FA20580AFC5FB1
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

Jarod Wilson wrote:
> Stefan Richter wrote:
>> Also on i386, dvgrab successfully grabs via a NEC based OHCI 1.0 CardBus
>> card.  Except that it segfaults on exit.  This is the same problem as
>> mentioned before for i386 and OHCI 1.1 cards without the patch.  It also
>> segfaults when it reaches the point where the first file is closed and a
>> new file created; i.e. the file-size autosplit which is per default at
>> 1000 MB.  This problem is perhaps the same as the segfault-on-exit
>> problem, and I noticed now that it also happens when using the OHCI 1.1
>> cards without the patch.
>=20
> I believe the segfault on exit is fixed in post-3.0 dvgrab cvs, which
> carries a fix based on a patch I put into the Fedora dvgrab a little
> while back.
>=20
> https://bugzilla.redhat.com/show_bug.cgi?id=3D331271

I'm pretty sure that both segfaults you saw were indeed that same issue,
as I just got a capture that spanned 3 files w/o a problem.

>> Lastly, dvgrab behaves with my VT6306(?) CardBus card similarly as you
>> described for OHCI 1.0 VT6307:  It starts to capture and the output file
>> grows 146 kB big, but then it sits there and doesn't do anything
>> anymore.  lspci:
>> 06:00.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host
>> Controller (rev 46)
>=20
> That's the same name and rev as the PCI card I've visually verified as a
> VT6306. Hrm.

I didn't beat heavily on my VT6306. Turns out that it does occasionally
fail to get beyond a frame or two, but not very often.

> However, I think there's
> actually at least a slight chance this fix for the OHCI 1.1 regression
> might also fix capture on my OHCI 1.0 VT6307's... I'll definitely give
> that a look tomorrow too.

Nope, the VT6307's still hang on me most of the time. Odd that the
VT6306 only *hangs* once in a while, while the VT6307 only *works* once
in a while...

As for remedying the OHCI 1.1 regression, I think the fix to check for b
=3D 0x11 is indeed the ticket. With that added to the v2 patch, I've
successfully captured video in OHCI 1.0 packet-per-buffer mode on Via
VT6306 (PCI), Agere FW323 (PCI) and NEC OrangeLink (PCI) chipsets and in
OHCI 1.1 dual-buffer mode on Ti XIO2200A (PCIe), NEC uPD72874 (PCI), Ti
TSB41AB2 (PCI, on SB Audigy) and Apple UniNorth (PowerBook G4 onboard)
chipsets. Look for a version 3 patch coming soon to a mailbox near you...

--=20
Jarod Wilson
jwilson@redhat.com



--------------enigDADF108256FA20580AFC5FB1
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (GNU/Linux)
Comment: Using GnuPG with Fedora - http://enigmail.mozdev.org

iD8DBQFHVExLtO+bni+75QMRAnQhAJ9p4QIWdgux8HXzUqyffYKiJHM7uACeNKcb
U/8K0Xx4UBDkqnOzOChKNiU=
=SCX7
-----END PGP SIGNATURE-----

--------------enigDADF108256FA20580AFC5FB1--



