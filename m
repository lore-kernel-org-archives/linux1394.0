Subject: Re: [PATCH] eth1394: dev file [Report about error: unknown bus]
From: Paul Blazejowski <paulb@blazebox.homeip.net>
In-Reply-To: <417736B5.7070009@osdl.org>
References: <1098244606.7230.7.camel@blaze.homeip.net>
	 <20041020042704.GA12210@vrfy.org>
	 <1098250425.4907.16.camel@blaze.homeip.net>
	 <20041020131717.GB13394@vrfy.org>
	 <1098294298.4902.4.camel@blaze.homeip.net>
	 <20041020204411.GA14403@vrfy.org>  <4176F441.9040806@osdl.org>
	 <1098331787.5381.5.camel@blaze.homeip.net>  <417736B5.7070009@osdl.org>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-ygE6SUa1YPu2ijufbg+Y"
Message-Id: <1098332566.5381.16.camel@blaze.homeip.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 20 21:30:26 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Randy.Dunlap" <rddunlap@osdl.org>
Cc: Kay Sievers <kay.sievers@vrfy.org>, linux-hotplug-devel@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

--=-ygE6SUa1YPu2ijufbg+Y
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 2004-10-20 at 21:10 -0700, Randy.Dunlap wrote:

> > Randy applied the patch to kernel 2.6.9 and now eth1394 creates symlink
> > under /sys/class/net/eth2
> >=20
> > lrwxrwxrwx  1 root root    0 2004-10-20 23:58 device
> > -> ../../../devices/pci0000:00/0000:00:0d.0/fw-host0/
> >=20
> > Thank you,
> >=20
> > Paul
>=20
> So is this correct?  Does it do the right thing?

udev still complains about bus specific file
unavailable=20

Oct 20 23:58:12 blaze wait_for_sysfs[2039]: either wait_for_sysfs (udev
040) needs an update to handle the device
'/devices/pci0000:00/0000:00:0d.0/fw-host0' properly (bus specific file
unavailable) or the sysfs-support of your device's driver needs to be
fixed, please report to <linux-hotplug-devel@lists.sourceforge.net>
Oct 20 23:58:12 blaze ieee1394.agent[4202]: ... no drivers for IEEE1394
product 0x/0x/0x

Regards,

Paul
--=20
FreeBSD -- The Power to Serve!

--=-ygE6SUa1YPu2ijufbg+Y
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.6 (GNU/Linux)

iD8DBQBBdzmWv0+bfGBjm98RAuS6AKC3wDysB1hs8EGtSkgJG+9qs+BLUgCgpLnG
yF5QhkCNzDWyzi2wdSl1YNA=
=f/ZU
-----END PGP SIGNATURE-----

--=-ygE6SUa1YPu2ijufbg+Y--




