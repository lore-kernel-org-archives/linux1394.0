Subject: Re: Can't get dv1394 to work on 2.6
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <BAY9-F22alkXh3wFDxc00001d27@hotmail.com>
References: <BAY9-F22alkXh3wFDxc00001d27@hotmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-EVP8zu1dywuPHvLo1mF+"
Message-Id: <1076450826.30985.26.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 10 14:08:02 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: sean darcy <seandarcy@hotmail.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--=-EVP8zu1dywuPHvLo1mF+
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 2004-02-10 at 14:10, sean darcy wrote:
> I'm trying to get dv1394 to work. When I capture without it
> get dropped frames every 5 -10 seconds - sometimes in
> bunches.
>=20
> So I rebuilt 2.6 with:

> But, /proc/bus does NOT have ieee1394.  I made the /dev/dv1394
> using the instructions on the dv1394 site.

under, 2.6 /proc/bus/ieee1394 is gone and is replaced with
/sys/bus/ieee1394. You can use tree on that file path to report
information.

> When I run dvgrab I get:
>=20
> dvgrab --autosplit --dv1394 --frames 8000 jan2004
> dv1394 open: No such file or directory
> dv1394 open: /dev/ieee1394/dv/host0/PAL/in
> ""     0.00 MB 0 frames
> Capture Stopped
> Segmentation fault
>=20
>=20
> FWIW I'm using NTSC, and /dev/ieee1394 does not exist.  Should
> it?  /dev/video1394 does exist.

/dev/ieee1394 only exists if something created it--your distro, you, or
devfs. The page that told you how to make /dev/dv1394 also mentions the
preferred naming convention created by dv1394 under devfs:
/dev/ieee1394/dv/host0/NTSC/in, etc. dvgrab can not magically know how
you named that file, so it defaults to the preferred naming convention
and not /dev/dv1394 --although it should probably try /dev/dv1394 the
first time open fails (note to self). Do not be be surprised by the
usage of a /dev file with PAL in it. Remember, it is just a name! dvgrab
is able to "magically" ;-) handle either PAL or NTSC. You can tell
dvgrab the device file name by supplying an argument: --dv1394
/dev/dv1394.

Finally, to prevent the next set of problems for you. Please make sure
you are using the latest release of libdv: http://sf.net/projects/libdv.
It contains an updated kernel header for the dv1394 module to let
applications work on 2.6.



--=-EVP8zu1dywuPHvLo1mF+
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.3 (GNU/Linux)

iD8DBQBAKVYKRYZi/OsSN+sRArTAAJ47JDaAL7I3Kr/ldCZmQedthcPHQACgux+W
7koJ3hDxgERNMgwKf60YgnI=
=g+qV
-----END PGP SIGNATURE-----

--=-EVP8zu1dywuPHvLo1mF+--




