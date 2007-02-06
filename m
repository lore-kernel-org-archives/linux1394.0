Date: Wed, 7 Feb 2007 00:23:38 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 9/11] Use atomic_t's for serial numbers.
In-Reply-To: <59ad55d30702061354t4902093mbedaaa2a756d2bf2@mail.gmail.com>
Message-ID: <tkrat.aabb02e4889dceef@s5r6.in-berlin.de>
References: <1170791380180-git-send-email-krh@redhat.com>
	<11707913851258-git-send-email-krh@redhat.com>
	<11707913862039-git-send-email-krh@redhat.com>
	<11707913862619-git-send-email-krh@redhat.com>
	<1170791386371-git-send-email-krh@redhat.com>
	<1170791386670-git-send-email-krh@redhat.com>
	<1170791386847-git-send-email-krh@redhat.com>
	<11707913871565-git-send-email-krh@redhat.com>
	<1170791387717-git-send-email-krh@redhat.com>
	<45C8F3D4.2050902@s5r6.in-berlin.de>
	<59ad55d30702061354t4902093mbedaaa2a756d2bf2@mail.gmail.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=iso-8859-1; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

From: =3D?utf-8?q?Kristian_H=3DC3=3DB8gsberg?=3D <krh@redhat.com>
Subject: [PATCH 9/11] Use atomic_t's for serial numbers.
Date: Tue,  6 Feb 2007 14:49:38 -0500

Signed-off-by: Kristian H=C3=B8gsberg <krh@redhat.com>

Use atomic_inc_return.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Index: linux-2.6.20/drivers/firewire/fw-card.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- linux-2.6.20.orig/drivers/firewire/fw-card.c
+++ linux-2.6.20/drivers/firewire/fw-card.c
@@ -367,9 +367,9 @@ void
 fw_card_initialize(struct fw_card *card, const struct fw_card_driver *driv=
er,
 		   struct device *device)
 {
-	static int index;
+	static atomic_t index =3D ATOMIC_INIT(-1);
=20
-	card->index =3D index++;
+	card->index =3D atomic_inc_return(&index);
 	card->driver =3D driver;
 	card->device =3D device;
 	card->current_tlabel =3D 0;
Index: linux-2.6.20/drivers/firewire/fw-device.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- linux-2.6.20.orig/drivers/firewire/fw-device.c
+++ linux-2.6.20/drivers/firewire/fw-device.c
@@ -434,7 +434,7 @@ static void fw_device_shutdown(struct wo
=20
 static void fw_device_init(struct work_struct *work)
 {
-	static int serial;
+	static atomic_t serial =3D ATOMIC_INIT(-1);
 	struct fw_device *device =3D
 		container_of(work, struct fw_device, work.work);
=20
@@ -460,7 +460,7 @@ static void fw_device_init(struct work_s
 	device->device.release =3D fw_device_release;
 	device->device.parent =3D device->card->device;
 	snprintf(device->device.bus_id, sizeof device->device.bus_id,
-		 "fw%d", serial++);
+		 "fw%d", atomic_inc_return(&serial));
=20
 	if (alloc_chrdev_region(&device->device.devt, 0, 1, "fw")) {
 		fw_error("Failed to register char device region.\n");


--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D --=3D- --=3D=3D=3D
http://arcgraph.de/sr/




