From: Olaf Hering <olh@suse.de>
Subject: Re: 2.6 sbp2 runs only at half speed
Message-ID: <20040426141040.GD5000@suse.de>
References: <20040426085920.GA26119@suse.de> <20040426121226.GK3647@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20040426121226.GK3647@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 26 07:13:21 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>, Benjamin Herrenschmidt <benh@kernel.crashing.org>
Cc: linux1394-devel@lists.sourceforge.net

 On Mon, Apr 26, Ben Collins wrote:

> > /dev/sda:
> >  Timing buffer-cache reads:   800 MB in  2.01 seconds =3D 398.47 MB/sec
> >  Timing buffered disk reads:   16 MB in  3.10 seconds =3D   5.17 MB/sec
>=20
> I get this on sparc64 with 2.6.6-rc2:
>=20
>  Timing buffer-cache reads:   544 MB in  2.00 seconds =3D 272.00 MB/sec
>  Timing buffered disk reads:   60 MB in  3.06 seconds =3D  19.61 MB/sec

same on an intel sony system. doh! ppc32 broken.

Benh, I assign that to you.  ;)

--=20
USB is for mice, FireWire is for men!

sUse lINUX ag, n=C3=9CRNBERG



