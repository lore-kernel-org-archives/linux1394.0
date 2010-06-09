Message-ID: <4C1020FB.6030102@s5r6.in-berlin.de>
Date: Thu, 10 Jun 2010 01:17:15 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: send_phy_packet
References: <D2C66C68-3E2B-4E6A-8CE5-0DFE489EB0CB@etit.tu-chemnitz.de>
	<897588E5-1CE0-47B0-9112-80729E9D62C7@etit.tu-chemnitz.de>
In-Reply-To: <897588E5-1CE0-47B0-9112-80729E9D62C7@etit.tu-chemnitz.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Sebastian_Sch=FCppel?= <sebastian.schueppel@etit.tu-chemnitz.de>
Cc: linux1394-devel@lists.sourceforge.net

Sebastian Sch=FCppel wrote:
> and the corresponding changes in libraw
[...]
> --- a/src/fw.c
> +++ b/src/fw.c
> @@ -932,8 +932,19 @@ int fw_wake_up(fw_handle_t handle)
>=20=20
>  int fw_phy_packet_write (fw_handle_t handle, quadlet_t data)
>  {
> -	errno =3D ENOSYS;
> -	return -1;
> +	//errno =3D ENOSYS;
> +	struct fw_cdev_send_phy_packet packet;
> +	int ioctl_nr =3D FW_CDEV_IOC_SEND_PHY_PACKET;
> +	int fd, retval;
> +
> +	fd =3D handle->ioctl_fd;
> +=09
> +	memset(&packet, 0, sizeof(packet));
> +	packet.data =3D data;
> +	packet.generation =3D handle->generation;
> +
> +	return ioctl(fd, ioctl_nr, &packet);
> +=09
>  }

The memset is superfluous.

Instead of removing the old function body and adding the new one, the
new and old bodies should both be there and be put into an
#ifdef FW_CDEV_IOC_SEND_PHY_PACKET
...
#else
...
#endif
conditional.  This is ugly but preserves source-compatibility to older
kernel headers.  See fw-iso.c::fw_read_cycle_timer().
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- -=3D=3D- -=3D-=3D-
http://arcgraph.de/sr/



