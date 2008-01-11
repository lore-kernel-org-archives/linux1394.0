Message-ID: <4787C0F9.9060207@redhat.com>
Date: Fri, 11 Jan 2008 14:18:17 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: v4 Dynamically allocate buffers for
	DMA descriptors
References: <1199658102.30959.10.camel@pisces.mit.edu>	<59ad55d30801100725k44014236m2469e94d5aae3cf7@mail.gmail.com>
	<478791A1.2050001@redhat.com> <47879BCC.9090109@s5r6.in-berlin.de>
In-Reply-To: <47879BCC.9090109@s5r6.in-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enigCDBFE5845F991C7393F32FED"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigCDBFE5845F991C7393F32FED
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Stefan Richter wrote:
> Jarod Wilson wrote:
>> I like it too. Only complaint I have at the moment is that it triggers l=
ockdep
>> spew with lockdep validation turned on. Dunno if its a valid complaint, =
or if
>> there's simply some lockdep annotation required...
>>
>>
>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>> [ INFO: possible recursive locking detected ]
>> 2.6.24-0.147.rc7.git2.fc9.fw #1
>> ---------------------------------------------
>> swapper/0 is trying to acquire lock:
>>  (&q->lock){++..}, at: [<ffffffff8102e710>] __wake_up+0x22/0x4f
>>
>> but task is already holding lock:
>>  (&q->lock){++..}, at: [<ffffffff8102e710>] __wake_up+0x22/0x4f
> [...]
>=20
> Looks just as invalid to me as this older lockdep trace:
> https://bugzilla.redhat.com/show_bug.cgi?id=3D323411
> (October 2007, 2.6.23-0.222.rc9.git4.fc8, 2.6.23-1.fc8)
>=20
> __wake_up will never ever run recursively.
> I once (or twice?) inquired at LKML but didn't get an echo.

Seems perhaps somehow it can, there's a bit of recent discussion about it o=
n lkml:

http://groups.google.com/group/fa.linux.kernel/browse_thread/thread/536c547=
f11b2fbfd/2d9f8844428cda6c?lnk=3Draot

However, despite the lockdep spew, I think I wanna give the thumbs up to th=
is
patch anyway, because I think it definitely does a lot more good than harm,
given that my ohci 1.0 controllers (and yours) can now do iidc streaming
w/this patch.

So please feel free to add:

Signed-off-by: Jarod Wilson <jwilson@redhat.com>

--=20
Jarod Wilson
jwilson@redhat.com



--------------enigCDBFE5845F991C7393F32FED
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (GNU/Linux)
Comment: Using GnuPG with Fedora - http://enigmail.mozdev.org

iD8DBQFHh8D5tO+bni+75QMRAmmPAJ4gbkRCP1fF5GwC7z8vgBetTfPqyACZAcnQ
A9u9Try9KFRbujcPkEFHfJU=
=dOVy
-----END PGP SIGNATURE-----

--------------enigCDBFE5845F991C7393F32FED--



