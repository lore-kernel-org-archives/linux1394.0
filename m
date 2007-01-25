Message-ID: <45B917CF.3020709@s5r6.in-berlin.de>
Date: Thu, 25 Jan 2007 21:49:19 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 6/13] Add lock opcodes to fw-device-cdev.h
References: <20070125065129.GF2840@dinky.bitplanet.net>
In-Reply-To: <20070125065129.GF2840@dinky.bitplanet.net>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian H=F8gsberg wrote:
> +#define TCODE_LOCK_VENDOR_SPECIFIC	0x17

It is called "vendor-dependent" in IEEE 1394. Maybe
TCODE_LOCK_VENDOR_DEPENDENT would be better here. Although I doubt that
anyone will ever care.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D ---=3D =3D=3D--=3D
http://arcgraph.de/sr/



