Subject: Re: Takers on converting dv/amdtp/video1394 to rawiso code?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <404E4A3B.7000908@bitplanet.net>
References: <20040301041558.GJ1078@phunnypharm.org>
	 <40438FC3.60009@bitplanet.net> <20040301201152.GD1078@phunnypharm.org>
	 <40439D45.1040900@bitplanet.net> <20040301202646.GG1078@phunnypharm.org>
	 <404A1C27.6060401@bitplanet.net>
	 <1078633886.2625.62.camel@kino.dennedy.org>
	 <404B1458.8070807@bitplanet.net>
	 <1078674859.26273.11.camel@kino.dennedy.org>
	 <404CFC88.5090503@bitplanet.net>
	 <1078841832.26270.149.camel@kino.dennedy.org>
	 <404E4A3B.7000908@bitplanet.net>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-TTUvfIlMtIO4+y6BgL8P"
Message-Id: <1078877019.26273.156.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  9 16:22:02 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--=-TTUvfIlMtIO4+y6BgL8P
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

On Tue, 2004-03-09 at 17:50, Kristian H=F8gsberg wrote:

> Shouldn't the plug register structs be prefixed with iec61883_ also?

yes, I overlooked them.

> By the way, is there a tool to generate autogen.sh files did you use a=20
> newer template?  I just copied the one from libraw1394.

I am not aware of any tool; the script is little more than version
checks and calling the tools in the proper order. I just copied it from
another of my projects; I forget which. I find that the script changes
from project to project to respond to various issues and things that
popup --like pulling in gnome macros or called gettextize.

Think I'll toy around with some DV tonight and port over some of my plug
utilities for testing.


--=-TTUvfIlMtIO4+y6BgL8P
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.3 (GNU/Linux)

iD8DBQBATltbRYZi/OsSN+sRAskwAKCWFn0R/5aI4WI/b8vsTYE6pBMIXACg2rpk
xzbpHnFiMxLq4jzKj4Ni2rU=
=fx+6
-----END PGP SIGNATURE-----

--=-TTUvfIlMtIO4+y6BgL8P--




