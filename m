Subject: Re: DAC-100 and Bus Resets.
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <00f301c3fb15$fd0082e0$e0c2aa84@fusion>
References: <9AB22454EB544F42AB0AEFF44DB325EF0AD03C@dlee2k05.ent.ti.com>
	 <00f301c3fb15$fd0082e0$e0c2aa84@fusion>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-SIS4ct1zeyI0e4l/pIgb"
Message-Id: <1077811968.25979.369.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 26 08:24:04 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Judd Tracy <jtracy@ist.ucf.edu>
Cc: "Curran, Dominic" <dcurran@ti.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--=-SIS4ct1zeyI0e4l/pIgb
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 2004-02-24 at 15:37, Judd Tracy wrote:
> Forgive me for my ignorance, but what is an oPCR and how do I control
> it?

libplug1394 in libavc1394 CVS at http://sf.net/projects/libavc1394/
provides convenient access to read and change oPCR. However, I strongly
believe this is not your problem; I have the bigger brother datavideo
DAC-2. These devices are designed for compatibility with consumer
desktop video editing packages and thereby use simple av/c commands for
switching mode and use broadcast iso channel 63 by default without
requiring establishing a broadcast or peer-to-peer connection and
channel on the MPR/PCR.

>         ----- Original Message -----=20
>         From: Curran, Dominic
>         To: Linux1394-Devel
>         Sent: Tuesday, February 24, 2004 3:21 PM
>         Subject: RE: DAC-100 and Bus Resets.
>=20=20=20=20=20=20=20=20=20
>=20=20=20=20=20=20=20=20=20=20
>         It may not be the bus reset that is really needed...it maybe
>         that you need to change the oPCR. Are you already doing this ?

I do not think the reset should be necessary either, but check the
topology and /proc/bus/ieee1394/devices. Is the root device also cycle
master? Also check your dmesg log to make sure you are not stuck in a
bus reset loop.=20=20


--=-SIS4ct1zeyI0e4l/pIgb
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.3 (GNU/Linux)

iD8DBQBAPhsARYZi/OsSN+sRAhVPAJ4l4kFQ5TzlbWwTDSvd9b+7RTZFfACfb7Wj
dWo1LFwD5RUIZILpjOo6drQ=
=wZ4j
-----END PGP SIGNATURE-----

--=-SIS4ct1zeyI0e4l/pIgb--




