Message-ID: <45C8F3D4.2050902@s5r6.in-berlin.de>
Date: Tue, 06 Feb 2007 22:32:04 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 9/11] Use atomic_t's for serial numbers.
References: <1170791380180-git-send-email-krh@redhat.com>
	<11707913851258-git-send-email-krh@redhat.com>
	<11707913862039-git-send-email-krh@redhat.com>
	<11707913862619-git-send-email-krh@redhat.com>
	<1170791386371-git-send-email-krh@redhat.com>
	<1170791386670-git-send-email-krh@redhat.com>
	<1170791386847-git-send-email-krh@redhat.com>
	<11707913871565-git-send-email-krh@redhat.com>
	<1170791387717-git-send-email-krh@redhat.com>
In-Reply-To: <1170791387717-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian H=F8gsberg wrote:
>  fw_card_initialize(struct fw_card *card, const struct fw_card_driver *dr=
iver,
>  		   struct device *device)
>  {
> -	static int index;
> +	static atomic_t index =3D ATOMIC_INIT(0);
>=20=20
> -	card->index =3D index++;
> +	card->index =3D atomic_read(&index);
> +	atomic_inc(&index);
>  	card->driver =3D driver;
>  	card->device =3D device;
>  	card->current_tlabel =3D 0;

If card->index is meant to be unique && fw_card_initialize could be run
concurrently, you had to atomically read-and-increment.

	static atomic_t index =3D ATOMIC_INIT(-1);

	card->index =3D atomic_inc_return(&index);

[But if card->index doesn't have to be unique || fw_card_initialize
can't be run concurrently, you don't need an atomic type...]

> diff --git a/drivers/firewire/fw-device.c b/drivers/firewire/fw-device.c
> index db7556c..cbac670 100644
> --- a/drivers/firewire/fw-device.c
> +++ b/drivers/firewire/fw-device.c
> @@ -434,7 +434,7 @@ static void fw_device_shutdown(struct work_struct *wo=
rk)
>=20=20
>  static void fw_device_init(struct work_struct *work)
>  {
> -	static int serial;
> +	static atomic_t serial =3D ATOMIC_INIT(0);
>  	struct fw_device *device =3D
>  		container_of(work, struct fw_device, work.work);
>=20=20
> @@ -460,7 +460,8 @@ static void fw_device_init(struct work_struct *work)
>  	device->device.release =3D fw_device_release;
>  	device->device.parent =3D device->card->device;
>  	snprintf(device->device.bus_id, sizeof device->device.bus_id,
> -		 "fw%d", serial++);
> +		 "fw%d", atomic_read(&serial));
> +	atomic_inc(&serial);
>=20=20
>  	if (alloc_chrdev_region(&device->device.devt, 0, 1, "fw")) {
>  		fw_error("Failed to register char device region.\n");

Ditto.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D --=3D- --=3D=3D-
http://arcgraph.de/sr/



