Date: Thu, 19 Jun 2014 15:32:03 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Possible bug in ieee1394_channel_modify
Message-ID: <20140619153203.38c605fb@kant>
In-Reply-To: <2966721402999120@web29g.yandex.ru>
References: <2966721402999120@web29g.yandex.ru>
Mime-Version: 1.0
Content-Type: text/plain; charset="koi8-r"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?koi8-r?B?7MHSyc/Oz9cg5MHOycnM?= <lariondan@yandex.ru>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On Jun 17 =EC=C1=D2=C9=CF=CE=CF=D7 =E4=C1=CE=C9=C9=CC wrote:
> In file main.c, func ieee1394_channel_modify, there is this:
> =9A
> if (c > 31 && c < 64) {
> =9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A addr +=3D CSR_CHANNELS_AVAI=
LABLE_LO;
> =9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A c -=3D 32;
> =9A=9A=9A=9A=9A=9A=9A } else if (c < 64)
> =9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A addr +=3D CSR_CHANNELS_AVAI=
LABLE_HI;
> =9A=9A=9A=9A=9A=9A=9A else
> =9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A=9A return -1;
> =9A
> This seems strange, since in first if() we check whether c
> belongs to the LO register.
> It would be more logical to check in the second if() whether
> c belongs to the HI register, i.e. compare it to 32, not 64.

It is strange but not a bug.  The code is equivalent with

	unsigned int c =3D channel;

	if (c > 31 && c < 64) {
		addr +=3D CSR_CHANNELS_AVAILABLE_LO;
		c -=3D 32;
	}

	if (c < 64 && !(c > 31))
		addr +=3D CSR_CHANNELS_AVAILABLE_HI;

	if (c >=3D 64)
		return -1;

which is equivalent with

	if (c >=3D 64)
		return -1

	if (c > 31) {
		addr +=3D CSR_CHANNELS_AVAILABLE_LO;
		c -=3D 32;
	} else {
		addr +=3D CSR_CHANNELS_AVAILABLE_HI;
	}
=09=09
which is arguably easier to read but indeed working the same way.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D=3D- -=3D=3D- =3D--=3D=3D
http://arcgraph.de/sr/



