Subject: Re: issue sending DV using dvconnect
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20040312163506.26298.qmail@web40413.mail.yahoo.com>
References: <20040312163506.26298.qmail@web40413.mail.yahoo.com>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-H2JKv2da6hyoXz7s3Xwv"
Message-Id: <1079191776.9874.20.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar 13 07:31:01 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Todd <to_dd@yahoo.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--=-H2JKv2da6hyoXz7s3Xwv
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 2004-03-12 at 11:35, Todd wrote:
> I'm having a problem with the dvconnect application.=20
> The capture function works perfectly.  I'm having the
> issue when I attempt to send DV to a Pinnacle Systems
> MovieBoxDV.=20=20

> 1. Power up the Pinnacle Movie DV, the video output is
> a "black screen".
> 2. run the following:
>    # ./dvconnect -s kag.dv
>    the video screen briefly flashes grey blocks, then
> switches to colorbars.

Have you tried using dv1394? It is generally a better approach than
things based upon video1394.

> 3. run the command from the README.dvconnect
>    # ./dvconnect -s --syt-offset=3D11000 <kag.dv=09
>    a segmentation fault occurs

Just remove the '<'
If you really want to read from stdin you now have to put '-- ' on the
command line.

> It looks like the "poptGetNextOpt" function call from
> the following section of code causes the segmentation
> fault.

popt is an abomination, but I do not believe the lib itself is the
problem. Anyway, you are using an old version of libdv and dvconnect,
and I can not reproduce the problem; so, it must already be fixed.

> Here are some details on my configuration:
>   RedHat 8, 2.4.18

Oh, I see, dv1394 is not generally available on this version of the
kernel unless RedHat's highly customised kernel adds a much newer
version of ieee1394.



--=-H2JKv2da6hyoXz7s3Xwv
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.3 (GNU/Linux)

iD8DBQBAUyjgRYZi/OsSN+sRAmFXAKCTpJSLvMexKQ+Fq9Hc2g8bTMqHzwCg4xA6
JiELLFM1fZy8+HxTfPBO5w8=
=xLy7
-----END PGP SIGNATURE-----

--=-H2JKv2da6hyoXz7s3Xwv--




