From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Minimize the latancy of DVTS
Message-ID: <20030131130659.A20224@morpheus>
References: <OF5B90FEBB.F17D72A2-ONC1256CBF.004CD719@guardianit.se>
Mime-Version: 1.0
In-Reply-To: <OF5B90FEBB.F17D72A2-ONC1256CBF.004CD719@guardianit.se>; from Mathias.Sundman@sungard.se on Fri, Jan 31, 2003 at 03:24:58PM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 31 10:08:04 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathias Sundman <Mathias.Sundman@sungard.se>
Cc: linux1394-devel@lists.sourceforge.net

* Mathias Sundman (Mathias.Sundman@sungard.se) wrote:
> Thanks for the code Dan. That was exactly what I needed to get started.
> However, getting these new features up and running wasn=B4t as easy as I
> had expected. First I tried to get a 2.4.20 kernel system running, but
> that didn=B4t work with the latest revision of trunk, so I reverted to
> rev756, and that seemed to compile fine in 2.4 but then I ran into other
> problems, but now finally I have a 2.5.59 system with rev758 up and
> running.=20

To get rawiso you need the latest revision of both ieee1394 SVN trunk
and libraw1394 SVN trunk. I don't think the latest rawiso code has
entered the kernel yet.

> Now, finally I=B4ve found the problem, but I don=B4t understand why, that=
=B4s
> what I want you to tell me =3D)
>=20
> data[0] =3D raw1394_get_local_id(handle);
>=20
> This results in that data[0] =3D 0xc0! Why?!

This bug was *just* discovered yesterday. The line should read:

data[0] =3D raw1394_get_local_id(handle) & 0x3f;

i.e. get rid of the high bits, just use the low bits from get_local_id().

Regards,
Dan



