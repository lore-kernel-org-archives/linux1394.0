Subject: Re: Takers on converting dv/amdtp/video1394 to rawiso code?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20040301041558.GJ1078@phunnypharm.org>
References: <20040301041558.GJ1078@phunnypharm.org>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-Y0vM1e9xAsA2X+qErLJz"
Message-Id: <1078243706.15928.57.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  2 08:22:08 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--=-Y0vM1e9xAsA2X+qErLJz
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Sun, 2004-02-29 at 23:15, Ben Collins wrote:
> Anyone using these drivers willing to make the changes to support the
> rawiso code (iso.c) as opposed to directly accessing OHCI? This would
> decouple these drivers from OHCI1394 and would make them more portable
> for new adapters (or adapters on embedded systems).

Obviously, libiec61883 would be a big help. I have been thinking more
about work on libiec61883 for the following reasons:
1) I want to add rawiso support to dvgrab, so I should put my routine
that collects and properly places DIF packets within a frame there.
2) I have had libplug1394 in unreleased libavc1394 for a long time now,
and libiec61883 is a better place for it.
3) I have some basic connection mangement procedures code in dv1394d,
that I should copy into this lib for a more appropriate home and for
re-use.

All of the above are easy to accomplish as well as the following:
1) I have mpeg2-ts reception code in a mpg1394grab program that could
easily be put in.
2) DV transmission code is also easy.
3) We have mpeg2-ts transmission code in ddr1394, but it needs to be
converted from C++.
4) Someone could rip core amdtpplay functionality for inclusion.

Next, the rawiso API has some recent changes to accomodate more explicit
control over the receive mode, and I suspect at least one more change is
required to make it suitable as a new backend for libdc1394. It needs to
provide a timestamp somehow when a packet with the sync bit is set (at
the beginning of a frame instead of the end as currently in video1394).
I think this is very important to get resolved to render the API stable.

Finally, my feeling is that with the above, dv1394 and video1394 are
completely unnecessary. IMHO, the only reason then to have protocol
modules is to make DV and IIDC compatible with V4L2. I see the V4L2
header already includes a DV format identifier. Also, many other
providers of MPEG2-TS, like the WinTV PVR, are V4L2 compliant. Or,
should the vloopback module be updated and made a standard kernel module
to facilitate userspace providers based upon libiec61883 and libdc1394?
I already have a decent V4L provider for libdc1394 that I have
continually improved upon over the past few months.



--=-Y0vM1e9xAsA2X+qErLJz
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.3 (GNU/Linux)

iD8DBQBARLF6RYZi/OsSN+sRAigHAKDnCQaM4I9ov5egilNI+wWT/wKf6QCdEsKH
YFBGe9arf/YRDYbtBJ3HWK0=
=rLfa
-----END PGP SIGNATURE-----

--=-Y0vM1e9xAsA2X+qErLJz--




