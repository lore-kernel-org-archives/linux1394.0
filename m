Subject: Disconnect video1394-cameras
From: Yves =?ISO-8859-1?Q?J=E4ger?= <yj@fraenz-jaeger.de>
Content-Type: multipart/mixed; boundary="=-8YtUVw7eVJ7Z5O+nMwQi"
Message-Id: <1119016864.1223.24.camel@dilbert>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 17 07:01:27 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=-8YtUVw7eVJ7Z5O+nMwQi
Content-Type: text/plain; charset="ISO-8859-15"
Content-Transfer-Encoding: quoted-printable

Hi,

in my project I had to detect when a IIDC camera gets disconnected from
the firewire bus.

eg. when dc1394_multiview runs and a camera is disconnected
dc1394_multiview hangs.

With the attached patch, the dc1394_dma capture routines return -1 whith
errno=3D=3DEIO when a camera is disconnected.

Perhaps there is a better solution for my problem.

Looking forward to your comments

Yves J=E4ger=20

--=20
Fr=E4nz & Jaeger GmbH
Schurzelter Str. 27
52074 Aachen (Germany)
http://www.fraenz-jaeger.de

--=-8YtUVw7eVJ7Z5O+nMwQi
Content-Type: text/plain; charset="ISO-8859-15"; name=video1394.diff
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline; filename=video1394.diff

Index: video1394.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- video1394.c	(revision 1286)
+++ video1394.c	(working copy)
@@ -138,6 +138,7 @@
 	struct ti_ohci *ohci;
 	struct list_head context_list;
 	struct dma_iso_ctx *current_ctx;
+	char disconnect;
 };
=20
 #ifdef CONFIG_IEEE1394_VERBOSEDEBUG
@@ -775,6 +776,8 @@
 	unsigned long flags;
 	void __user *argp =3D (void __user *)arg;
=20
+	if (ctx->disconnect)
+		return -EIO;
 	switch(cmd)
 	{
 	case VIDEO1394_IOC_LISTEN_CHANNEL:
@@ -1033,7 +1036,9 @@
 			spin_unlock_irqrestore(&d->lock, flags);
 			wait_event_interruptible(d->waitq,
 					video1394_buffer_state(d, v.buffer) =3D=3D
-					 VIDEO1394_BUFFER_READY);
+					 VIDEO1394_BUFFER_READY || ctx->disconnect);
+			if (ctx->disconnect)
+				return -EIO;
 			if (signal_pending(current))
                                 return -EINTR;
 			spin_lock_irqsave(&d->lock, flags);
@@ -1194,7 +1199,9 @@
 			return 0;
 		case VIDEO1394_BUFFER_QUEUED:
 			wait_event_interruptible(d->waitq,
-					(d->buffer_status[v.buffer] =3D=3D VIDEO1394_BUFFER_READY));
+					(d->buffer_status[v.buffer] =3D=3D VIDEO1394_BUFFER_READY || ctx->dis=
connect));
+			if (ctx->disconnect)
+				return -EIO;
 			if (signal_pending(current))
 				return -EINTR;
 			d->buffer_status[v.buffer]=3DVIDEO1394_BUFFER_FREE;
@@ -1264,6 +1271,8 @@
 	INIT_LIST_HEAD(&ctx->context_list);
 	ctx->current_ctx =3D NULL;
 	file->private_data =3D ctx;
+	ctx->ohci->host->device.driver_data =3D file;
+	ctx->disconnect =3D 0;
=20
 	return 0;
 }
@@ -1276,6 +1285,7 @@
 	u64 mask;
=20
 	lock_kernel();
+	ohci->host->device.driver_data =3D NULL;
 	list_for_each_safe(lh, next, &ctx->context_list) {
 		struct dma_iso_ctx *d;
 		d =3D list_entry(lh, struct dma_iso_ctx, link);
@@ -1300,6 +1310,27 @@
 	return 0;
 }
=20
+static int video1394_suspend(struct device *dev, u32 state, u32 level)
+{
+	struct unit_directory *const ud   =3D container_of(dev, struct unit_direc=
tory, device);
+	struct file           *const file =3D ud->ne->host->device.driver_data;
+	struct file_ctx       *ctx;
+	struct list_head      *lh, *next;
+
+	if (!file)
+		return 0;
+	ctx =3D (struct file_ctx *)file->private_data;
+	if (!ctx)
+		return 0;
+	ctx->disconnect =3D 1;
+	list_for_each_safe(lh, next, &ctx->context_list) {
+		struct dma_iso_ctx *d =3D list_entry(lh, struct dma_iso_ctx, link);
+		if (waitqueue_active(&d->waitq))
+			wake_up_interruptible(&d->waitq);
+	}
+	return 0;
+}
+
 #ifdef CONFIG_COMPAT
 static long video1394_compat_ioctl(struct file *f, unsigned cmd, unsigned =
long arg);
 #endif
@@ -1348,6 +1379,7 @@
 	.driver		=3D {
 		.name	=3D VIDEO1394_DRIVER_NAME,
 		.bus	=3D &ieee1394_bus_type,
+		.suspend=3D video1394_suspend,
 	},
 };
=20

--=-8YtUVw7eVJ7Z5O+nMwQi--




