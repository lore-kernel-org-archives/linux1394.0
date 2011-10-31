Date: Mon, 31 Oct 2011 17:44:54 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: libraw1394 and libiec61883 backup repositories and tarballs
Message-ID: <20111031174454.18722820@stein>
In-Reply-To: <CABBVo1nQEedhp3aSzO37ATGWpoSa6Df8gi7aX2D8Un68MAT3Jg@mail.gmail.com>
References: <20110917204249.3902c539@stein>
	<CABBVo1nQEedhp3aSzO37ATGWpoSa6Df8gi7aX2D8Un68MAT3Jg@mail.gmail.com>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/zziJCDEtlcFS2oEd68PH6I9";
	protocol="application/pgp-signature"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux1394-user@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

--Sig_/zziJCDEtlcFS2oEd68PH6I9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sep 17 Dan Dennedy wrote:
> On Sat, Sep 17, 2011 at 11:42 AM, Stefan Richter
> <stefanr@s5r6.in-berlin.de> wrote:
> > since kernel.org is taking an extended time off without any hint when it
> > will come back, I uploaded copies of the git repositories and of the la=
st
> > source release tarballs of libraw1394 and libiec61883 to the following
> > places:
> >
> > git clone/pull/fetch:
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0git://git.user.in-berlin.de/s5r6/libraw1394.=
git
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0git://git.user.in-berlin.de/s5r6/libiec61883=
.git
> >
> > gitweb:
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0https://redmine.user.in-berlin.de/projects/l=
ibraw1394/repository
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0https://redmine.user.in-berlin.de/projects/l=
ibiec61883/repository
> >
> > tarballs:
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0https://redmine.user.in-berlin.de/projects/l=
ibraw1394/files
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0https://redmine.user.in-berlin.de/projects/l=
ibiec61883/files
> >
> > All of those are copied from my PC at home, except for
> > libiec61883-1.2.0.tar.gz which I didn't have anymore but found on the w=
eb
> > from a mirror of ftp.kernel.org. =C2=A0I compared the contents of this =
tarball
> > with the result of "make dist" and it is all well.
> >
> > Dan also still has got git trees but I don't know whether he has tarbal=
ls:
>=20
> Older tarballs are on http://sourceforge.net/projects/libraw1394/files/

Git trees have been restored at kernel.org now.  The URL of the kernel
driver repo has changed a bit (dropped the -2.6 suffix), the URLs of the
library repos are the original ones.

=3D=3D 1394 kernel drivers =3D=3D

git fetch/pull/clone:
	git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git
	http://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git
	https://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git

gitweb:
	http://git.kernel.org/?p=3Dlinux/kernel/git/ieee1394/linux1394.git
	https://git.kernel.org/?p=3Dlinux/kernel/git/ieee1394/linux1394.git

=3D=3D libraw1394 =3D=3D

git fetch/pull/clone:
	git://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git
	http://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git
	https://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git

gitweb:
	http://git.kernel.org/?p=3Dlibs/ieee1394/libraw1394.git
	https://git.kernel.org/?p=3Dlibs/ieee1394/libraw1394.git

=3D=3D libiec61883 =3D=3D

This is maintained by Dan, hence the master repo is located at

git fetch/pull/clone:
	git://dennedy.org/libiec61883.git

gitweb:
	http://www.dennedy.org/cgi-bin/gitweb.cgi?p=3Ddennedy.org/libiec61883.git
	https://www.dennedy.org/cgi-bin/gitweb.cgi?p=3Ddennedy.org/libiec61883.git

but a backup repo which I update irregularly is located at

git fetch/pull/clone:
	git://git.kernel.org/pub/scm/libs/ieee1394/libiec61883.git
	http://git.kernel.org/pub/scm/libs/ieee1394/libiec61883.git
	https://git.kernel.org/pub/scm/libs/ieee1394/libiec61883.git

gitweb:
	http://git.kernel.org/?p=3Dlibs/ieee1394/libiec61883.git
	https://git.kernel.org/?p=3Dlibs/ieee1394/libiec61883.git

I am not yet able to upload release tarballs of libraw1394 and libiec61883
to kernel.org and do not know when this will be reinstated.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D=3D =3D-=3D- =3D=3D=3D=3D=3D
http://arcgraph.de/sr/

--Sig_/zziJCDEtlcFS2oEd68PH6I9
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.17 (GNU/Linux)

iQIcBAEBAgAGBQJOrtCLAAoJEHnzb7JUXXnQhl8P/RuRc1i03ifsnyFrk7n6pUjS
1moBPIxf7wDPGICxKJtmPCTHWIjVnFlhB4crm2cY2WYWiKu2roB3bSJ0IkYco7vQ
dGbbXU4w/t9lY/rFziWJk5+nyW6c42ytNvu9pkCHnAg906IsWKRxI3TuEWByNEyq
GNVmR/MbFKV0oP2JdZtiLTdIhtoDmwvcIe5N8O/6mVoisqO5gCvDLNaF49N8KYAj
s2vQdBF6zMlagefuxneWSJvYZwQ8/LaGslpVll1QmWeonH8Ly49GA/nv4bEUW/CW
m4Wfavgr60vmN+712yxT8CWoQ5bkyWSEWbcwUwcUjJfPmRpkPYLAfAf6ZonNXzsk
Aat4oAzfb+ITuJrg83gEzPnqo0X1Pm2tqWjYsrqCW7FrZsQlftTMTJ8/XyXfXGV5
CpqJaI0AUHOqHoYpzt/0OHDTQvIwlS5rsRv7QTxIPCaDLXTopeMLXSFONiunozvR
qIdewfmdAqRxfuIUIlabB1VWmMupgNH7Z6ARogibcQda5KHYrFbRtmoXEza9czso
TGV5NEJ6w0lDkyIpB6t+Y52s8rnRap3O+74LLi5BxC6BalAmDs2sj6RctxQ3y02b
fMju0NxE3/ztnX4hUaNdOzDe4ChTdgRqTdEV0wSJxN65Q5/hq0FBzqr+/6PgUj/U
ThZimSyjIkrWF+E4wYfg
=D3wq
-----END PGP SIGNATURE-----

--Sig_/zziJCDEtlcFS2oEd68PH6I9--



