Subject: RE: Takers on converting dv/amdtp/video1394 to rawiso code?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <006c01c4007d$54ea26c0$78416b82@Quassia>
References: <006c01c4007d$54ea26c0$78416b82@Quassia>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-jCcS8EUnfmGPWG0GQl3Q"
Message-Id: <1078505566.7665.45.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar  5 09:09:05 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

--=-jCcS8EUnfmGPWG0GQl3Q
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 2004-03-02 at 12:39, Kurt Konolige wrote:
> I'm a heavy user of video1394, and I've hesitated to switch over to the
> rawiso code because it doesn't have some of the features of video1394.  In
> particular, the timestamp capability would be great.  I added a timestamp=
 at
> the end of the packet in video1394, because I didn't see any way to add it
> at the start of frame, which is really where it should be.
>=20
I am not ignoring your pleas :-)

Last night I made a test program to capture from my digital camera using
rawiso, and this helped me to better analyse the situation. Basically, I
agree with you. video1394 uses bufferfill and the sy bit to fill a
buffer large enough to hold a single video frame before returning that
to userspace. The rawiso API is strictly packet-oriented even when it
uses bufferfill mode, which it uses basically to support multichannel
reception on a single context. This means userspace must copy the
packets into a frame buffer, which is slightly less efficient than=20
video1394.=20

However, the situation worsens when you look at how to add timestamps.
Basically, one wants a timestamp of when the packet with the sy bit set
is received. This information is already provided to userspace.
Therefore, one would need an irq interval of 1 to make it most accurate,
which has its obvious disadvantages. However, the timestamping will be
at the whim of the scheduler running the tasklet.

It might be that the raw1394_iso_recv_start() sync parameter is supposed
to tell the dma program to send an interrupt on sync; however, setting
that to 1 for me causes strange stalling and re-starting behaviour. I
need to debug this further against a newer ieee1394 version. If we can
force an interrupt on sy, then I can add the timestamp in the interrupt
tasklet handler or ideally implemented very generically directly in the
irq handler that schedules a tasklet. Then, you and others that need
very low latency and accurate timestamping can test this. Do you expect
this to be sufficient or will the difference in buffer handling be the
ultimate killer?


--=-jCcS8EUnfmGPWG0GQl3Q
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.3 (GNU/Linux)

iD8DBQBASLBeRYZi/OsSN+sRAreuAJ9YRXWLEsAEpBWyQesEjrDp2/qmOACgkMAq
nAt/qP1ivw36pGtwcgeIPFo=
=bZth
-----END PGP SIGNATURE-----

--=-jCcS8EUnfmGPWG0GQl3Q--




