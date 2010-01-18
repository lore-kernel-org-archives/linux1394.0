Message-ID: <4B547154.40700@s5r6.in-berlin.de>
Date: Mon, 18 Jan 2010 15:33:56 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 2.6.32.2, kernel panic in: fwnet_write_complete
References: <574312453.20100114002526@gmail.com>
	<4B4E4D73.5060100@s5r6.in-berlin.de>
	<4B4E4FD7.9060403@s5r6.in-berlin.de>
	<4B53291A.5050901@s5r6.in-berlin.de>
	<1833218156.20100118151651@gmail.com>
In-Reply-To: <1833218156.20100118151651@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?0JjQu9GM0Y8g0JHQsNGB0LjQvQ==?= <basinilya@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

=D0=98=D0=BB=D1=8C=D1=8F =D0=91=D0=B0=D1=81=D0=B8=D0=BD wrote:
> SR> I created a tracker entry for this bug:
> SR> http://bugzilla.kernel.org/show_bug.cgi?id=3D15077
>=20
> Great. Commented there.

Thanks for the additional tests.  This confirms that the networking xmit
context races with the 1394 AT-req complete tasklet.  (This should not
be very hard to fix, but I still have a bit of the day job ahead of me
before I can write a patch.)

BTW, there is another possible race between the AT-req complete tasklet
and fwnet_remove, but that one is much less likely to ever happen.
Should be fixed too but is not as urgent.

> Will you receive notifications not being in bug's CC list?

Yes, I am watching the drivers_ieee1394 alias.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- ---=3D =3D--=3D-
http://arcgraph.de/sr/



