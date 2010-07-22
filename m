Date: Thu, 22 Jul 2010 20:04:27 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [review patch 3/2] firewire: nosy: note ioctls in ioctl-number.txt
In-Reply-To: <tkrat.8da176e6aa2f4ff6@s5r6.in-berlin.de>
Message-ID: <tkrat.96bc086a04f44e77@s5r6.in-berlin.de>
References: <tkrat.72756f504d6c0055@s5r6.in-berlin.de>
	<tkrat.ddc816ab75cce8ac@s5r6.in-berlin.de>
	<20100722090751.682f3b00.randy.dunlap@oracle.com>
	<4C487F2B.4040405@s5r6.in-berlin.de>
	<tkrat.8da176e6aa2f4ff6@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=iso-8859-1; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sf.net>
To: linux-kernel@vger.kernel.org
Cc: Kristian Hoegsberg <krh@bitplanet.net>, Randy Dunlap <randy.dunlap@oracle.com>, linux1394-devel@lists.sf.net

On 22 Jul, Stefan Richter wrote:
> These are the ioctls for the special-purpose misc device /dev/nosy, the
> interface to the IEEE 1394 packet sniffer/ protocol analyzer driver.
> Currently only the numbers 00...02 are in use; let's block a few more
> for unforeseen use cases.
>=20
> Cc: Randy Dunlap <rdunlap@xenotime.net>
> Cc: Kristian H=C3=B8gsberg <krh@bitplanet.net>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>=20
> As mentioned in patch 1/2, this is up for discussion.  These ioctls have
> been used during nosy's out-of-tree life for several years; but due to
> the nature of this driver and its frontend as special-purpose
> application on special hardware, an incompatible change of these ioctls
> in the process of mainline merge won't be overly hurtful.
>=20
>  Documentation/ioctl/ioctl-number.txt |    1 +
>  1 file changed, 1 insertion(+)
>=20
> Index: b/Documentation/ioctl/ioctl-number.txt
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- a/Documentation/ioctl/ioctl-number.txt
> +++ b/Documentation/ioctl/ioctl-number.txt
> @@ -79,6 +79,7 @@ Code  Seq#(hex)	Include File		Comments
>  0x22	all	scsi/sg.h
>  '#'	00-3F	IEEE 1394 Subsystem	Block for the entire subsystem
>  '$'	00-0F	linux/perf_counter.h, linux/perf_event.h
> +'&'	00-07	drivers/firewire/nosy-user.h
>  '1'	00-1F	<linux/timepps.h>	PPS kit from Ulrich Windl
>  					<ftp://ftp.de.kernel.org/pub/linux/daemons/ntp/PPS/>
>  '2'	01-04	linux/i2o.h
>=20

(Sorry, I mistyped the mailinglist address in that posting...)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- -=3D=3D=3D =3D-=3D=3D-
http://arcgraph.de/sr/


