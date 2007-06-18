Date: Mon, 18 Jun 2007 20:04:32 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH update] firewire: optimize gap count with 1394b leaf nodes
In-Reply-To: <59ad55d30706180918k4e2a04e4va8c6555938e5c742@mail.gmail.com>
Message-ID: <tkrat.eec2bf4b79b6257e@s5r6.in-berlin.de>
References: <tkrat.fbf885acd0c22f81@s5r6.in-berlin.de> 
	<20070611184822.GA25812@redhat.com>
	<466DAB7E.6030504@s5r6.in-berlin.de> 
	<tkrat.d5a6632ddd0e44ee@s5r6.in-berlin.de>
	<59ad55d30706180918k4e2a04e4va8c6555938e5c742@mail.gmail.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=iso-8859-1; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Kristian H=F8gsberg wrote:
> I'm careful to not change the card state until the tree build process
> have completed successfully, which is why I'm using the local
> topology_type.  The idea is that if the tree build fails, it should
> appear as nothing changed while we wait for the next bus reset.

There is still room for improvement, as there are sometimes sbp2 devices
destroyed and recreated when they could have been updated instead.  This
also applies to the old stack to some degree.  I'm not sure whether it
should be addressed in fw-core or fw-sbp2.  Probably the former, so that
userspace has more stable character devices on its hand.

While OS X's FireWire implementation has its share of stability issues
too (from an SBP-2 and IP-over-1394 user's point of view), I actually
saw mounted FireWire volumes survive brief plugout/plugin incidents
under OS X.  Device representations being retained this long would
especially be appreciated by people who run multiple disks, e.g.
multi-bridge enclosures, on a single bus.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D -=3D=3D- =3D--=3D-
http://arcgraph.de/sr/




