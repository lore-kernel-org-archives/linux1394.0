From: Sergey Vlasov <vsu@altlinux.ru>
Subject: Re: broken module aliases in amdtp, dv1394, raw1394, video1394
Message-ID: <20050807130749.GC13723@procyon.home>
References: <42F5EE72.8010802@s5r6.in-berlin.de>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="ncSAzJYg3Aa9+CRW"
Content-Disposition: inline
In-Reply-To: <42F5EE72.8010802@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Aug  7 06:09:32 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--ncSAzJYg3Aa9+CRW
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Sun, Aug 07, 2005 at 01:20:18PM +0200, Stefan Richter wrote:
> Several month ago, Sergey Vlasov reported this bug:
> http://bugzilla.kernel.org/show_bug.cgi?id=3D3966
> >$ grep MODULE_ALIAS_CHARDEV drivers/ieee1394/*.c
> >drivers/ieee1394/amdtp.c:MODULE_ALIAS_CHARDEV(IEEE1394_MAJOR,
> >IEEE1394_MINOR_BLOCK_AMDTP * 16);
> >drivers/ieee1394/dv1394.c:MODULE_ALIAS_CHARDEV(IEEE1394_MAJOR,
> >IEEE1394_MINOR_BLOCK_DV1394 * 16);
> >drivers/ieee1394/raw1394.c:MODULE_ALIAS_CHARDEV(IEEE1394_MAJOR,
> >IEEE1394_MINOR_BLOCK_RAW1394 * 16);
> >drivers/ieee1394/video1394.c:MODULE_ALIAS_CHARDEV(IEEE1394_MAJOR,
> >IEEE1394_MINOR_BLOCK_VIDEO1394 * 16);
> >
> >These lines produce broken entries in the module info (like
> >"alias=3Dchar-major-171-3 * 16"), which depmod then carries to the=20
> >modules.alias
> >file. Currently depmod and modprobe do not complain about this brokennes=
s.
>=20
> __stringify() does not evaluate the expression, at least not with
> gcc 3.4. And more than one minor number can be valid anyway.
>=20
> What is the solution? Replace MODULE_ALIAS_CHARDEV by multiple
> MODULE_ALIAS with fixed strings? If yes, the series of MODULE_ALIASes
> should be predifined at the same place as IEEE1394_MINOR_BLOCK_...,
> i.e. in ieee1394_core.h.

This does not seem to be possible - the preprocessor abilities are too
limited for this.  Either you define IEEE1394_MINOR_AMDTP_0,
IEEE1394_MINOR_AMDTP_1, ... (directly as numbers, not as
(IEEE1394_MINOR_BLOCK_AMDTP + n)), or just write the same numbers
directly into MODULE_ALIAS_CHARDEV definitions - either way looks bad.

For 2.4.x kernels, which have ieee1394_dispatch_open(), this problem
could be solved by sticking request_module() calls inside
ieee1394_dispatch_open().  However, 2.6.x has support for registering
just a range of minors in the driver core, therefore the only way to
load the appropriate module is to stick MODULE_ALIAS_CHARDEV for all
possible minors there.

> Or can we drop these aliases altogether?

Then the ability to load these modules automatically when the
corresponding file in /dev is accessed would be lost.  Of course, this
only matters with a static /dev - when using udev, there will not be
any device file until the module is loaded and devices are detected,
therefore with udev these aliases are really unneeded.

Most of drivers which use IEEE1394_MAJOR are loaded by hotplug anyway;
seems that the only problematic driver is amdtp (it does not have
MODULE_DEVICE_TABLE for some reason).  Maybe we can declare that all
highlevel IEEE1394 drivers should be loaded by hotplug, and remove
MODULE_ALIAS_CHARDEV from them.

--ncSAzJYg3Aa9+CRW
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.5 (GNU/Linux)

iD8DBQFC9gelW82GfkQfsqIRAm2EAJ9kKLFpkqJwrbZSRmpRM0KQZGD02QCfZhCO
iO+6OPr9+iR3cSZoPxaei1E=
=/3Ro
-----END PGP SIGNATURE-----

--ncSAzJYg3Aa9+CRW--



