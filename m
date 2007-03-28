Date: Wed, 28 Mar 2007 20:46:23 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] Fix the range check for the queue_iso payload pointer.
In-Reply-To: <59ad55d30703281119q51c383a1i3a5afc78d1653d83@mail.gmail.com>
Message-ID: <tkrat.6aaeb95a454f5bad@s5r6.in-berlin.de>
References: <1175045741643-git-send-email-krh@redhat.com> 
	<460AAB69.8080608@s5r6.in-berlin.de>
	<59ad55d30703281119q51c383a1i3a5afc78d1653d83@mail.gmail.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=utf-8; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On 28 Mar, Kristian H=C3=B8gsberg wrote:
> On 3/28/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>> And isn't there a better name than payload_end?
>> payload_limit or buffer_limit or whatever...
>=20
> Oh, yeah, I guess it does suggest that it's the end of the payload but
> it's really the end of the mmap'ed buffer.  What about 'buffer_end'?
> I'm typically using 'end' or '*_end' instead of '*_limit'.

From: =3D?utf-8?q?Kristian_H=3DC3=3DB8gsberg?=3D <krh@redhat.com>
Subject: [PATCH update] Fix the range check for the queue_iso payload point=
er.

Signed-off-by: Kristian H=C3=83=C2=B8gsberg <krh@redhat.com>
Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de> (renamed a variable)
---

 drivers/firewire/fw-device-cdev.c |   10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

Index: linux/drivers/firewire/fw-device-cdev.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- linux.orig/drivers/firewire/fw-device-cdev.c
+++ linux/drivers/firewire/fw-device-cdev.c
@@ -711,7 +711,7 @@ static int ioctl_queue_iso(struct client
 	struct fw_cdev_queue_iso request;
 	struct fw_cdev_iso_packet __user *p, *end, *next;
 	struct fw_iso_context *ctx =3D client->iso_context;
-	unsigned long payload, payload_end, header_length;
+	unsigned long payload, buffer_end, header_length;
 	int count;
 	struct {
 		struct fw_iso_packet packet;
@@ -732,11 +732,11 @@ static int ioctl_queue_iso(struct client
 	 * and the request.data pointer is ignored.*/
=20
 	payload =3D (unsigned long)request.data - client->vm_start;
-	payload_end =3D payload + (client->buffer.page_count << PAGE_SHIFT);
+	buffer_end =3D client->buffer.page_count << PAGE_SHIFT;
 	if (request.data =3D=3D 0 || client->buffer.pages =3D=3D NULL ||
-	    payload >=3D payload_end) {
+	    payload >=3D buffer_end) {
 		payload =3D 0;
-		payload_end =3D 0;
+		buffer_end =3D 0;
 	}
=20
 	if (!access_ok(VERIFY_READ, request.packets, request.size))
@@ -773,7 +773,7 @@ static int ioctl_queue_iso(struct client
 		if (u.packet.skip && ctx->type =3D=3D FW_ISO_CONTEXT_TRANSMIT &&
 		    u.packet.header_length + u.packet.payload_length > 0)
 			return -EINVAL;
-		if (payload + u.packet.payload_length > payload_end)
+		if (payload + u.packet.payload_length > buffer_end)
 			return -EINVAL;
=20
 		if (fw_iso_context_queue(ctx, &u.packet,


--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D --=3D=3D =3D=3D=3D--
http://arcgraph.de/sr/




