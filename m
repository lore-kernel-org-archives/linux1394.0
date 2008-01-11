Message-ID: <4787C997.1040104@redhat.com>
Date: Fri, 11 Jan 2008 14:55:03 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: v4 Dynamically allocate buffers for
	DMA descriptors
References: <1199658102.30959.10.camel@pisces.mit.edu>
	<59ad55d30801100725k44014236m2469e94d5aae3cf7@mail.gmail.com>
	<4787C0E8.1030602@s5r6.in-berlin.de>
	<tkrat.2c1f5fcc29d4eb59@s5r6.in-berlin.de>
In-Reply-To: <tkrat.2c1f5fcc29d4eb59@s5r6.in-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enigC821A179AB047EA295AE0501"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, David Moore <dcm@mit.edu>, linux1394-devel@lists.sourceforge.net

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigC821A179AB047EA295AE0501
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

Stefan Richter wrote:
>> David, are you OK with me committing this with the following changes:
>=20
> Date: Sun, 06 Jan 2008 17:21:41 -0500
> From: David Moore <dcm@MIT.EDU>
> Subject: firewire: fw-ohci: Dynamically allocate buffers for DMA descript=
ors
>=20
> Previously, the fw-ohci driver used fixed-length buffers for storing
> descriptors for isochronous receive DMA programs.  If an application
> (such as libdc1394) generated a DMA program that was too large, fw-ohci
> would reach the limit of its fixed-sized buffer and return an error to
> userspace.
>=20
> This patch replaces the fixed-length ring-buffer with a linked-list of
> page-sized buffers.  Additional buffers can be dynamically allocated and
> appended to the list when necessary.  For a particular context, buffers
> are kept around after use and reused as necessary, so there is no
> allocation taking place after the DMA program is generated for the first
> time.
>=20
> In addition, the buffers it uses are coherent for DMA so there is no
> syncing required before and after writes.  This syncing wasn't properly
> done in the previous version of the code.
>=20
> -
>=20
> This is the fourth version of my patch that replaces a fixed-length
> buffer for DMA descriptors with a dynamically allocated linked-list of
> buffers.
>=20
> As we discovered with the last attempt, new context programs are
> sometimes queued from interrupt context, making it unacceptable to call
> tasklet_disable() from context_get_descriptors().
>=20
> This version of the patch uses ohci->lock for all locking needs instead
> of tasklet_disable/enable.  There is a new requirement that
> context_get_descriptors() be called while holding ohci->lock.  It was
> already held for the AT context, so adding the requirement for the iso
> context did not seem particularly onerous.  In addition, this has the
> side benefit of allowing iso queue to be safely called from concurrent
> user-space threads, which previously was not safe.
>=20
> Signed-off-by: David Moore <dcm@acm.org>
> Signed-off-by: Kristian H=F8gsberg <krh@redhat.com>
> Signed-off-by: Jarod Wilson <jwilson@redhat.com>
>=20
> -
>=20
> Fixes the following issues:
>   - Isochronous reception stopped prematurely if an application used a
>     larger buffer.  (Reproduced with coriander.)
>   - Isochronous reception stopped after one or a few frames on VT630x
>     in OHCI 1.0 mode.  (Fixes reception in coriander, but dvgrab still
>     doesn't work with these chips.)
>=20
> Patch update: struct member alignment, whitespace nits
>=20
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

One more tiny formatting nit... Multi-line comment blocks should typically =
be:

/*
 * some stuff
 * blah
 */

Rather than:

/* some stuff
 * blah */

At least, that's what Kristain told me when we were working on the initial
ochi 1.0 ir bits. :)

--=20
Jarod Wilson
jwilson@redhat.com



--------------enigC821A179AB047EA295AE0501
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (GNU/Linux)
Comment: Using GnuPG with Fedora - http://enigmail.mozdev.org

iD8DBQFHh8mXtO+bni+75QMRApIIAJ9u8c/fqn73RedXYMMmk/tJkMGRpwCgm86o
tX18HxraFRJ50T12GLIbvvw=
=UDiF
-----END PGP SIGNATURE-----

--------------enigC821A179AB047EA295AE0501--



