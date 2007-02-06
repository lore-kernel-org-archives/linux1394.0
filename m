From: "Nicolas Turro" <Nicolas.Turro@inrialpes.fr>
Subject: RE: raw1394 recv minimal example ?
Date: Tue, 6 Feb 2007 17:38:32 +0100
Message-ID: <20070206173832254.00000003272@rodal>
In-Reply-To: <1170573008.26464.11.camel@PISCES.MIT.EDU>
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Robert Hailey <robert@cmediacorp.com>, "linux1394-user@lists.sourceforge.net" <linux1394-user@lists.sourceforge.net>

Hi David,

I performed more extensive tests today (with longer acquisition sessions, r=
eboots, rmod/modprobes, 2 different boards and 2 different cameras on the s=
ame PC), and sofar, my bug has not reappeared !!!
I re-packaged a fedora kernel rpm to include your patches, and i keep it pr=
eciously :-)

Nicolas

-----Message d'origine-----
De=A0: David Moore [mailto:dcm@MIT.EDU]=20
Envoy=E9=A0: dimanche 4 f=E9vrier 2007 08:10
=C0=A0: Nicolas Turro
Cc=A0: linux1394-devel@lists.sourceforge.net; Robert Hailey; linux1394-user=
@lists.sourceforge.net
Objet=A0: RE: raw1394 recv minimal example ?

Okay Nicolas, here is another patch to try.  I've tested this patch
pretty extensively and it solves the blank capture problem for me.  It
turns out there were two bugs I had to fix simultaneously before
anything worked.  One of them wasn't even in the firewire stack.  Please
let me know if it works for you.

By the way, during my testing prior to the fix, I observed a kernel
panic once during raw1394's iso receive functions.  This patch should
fix that too.  In short, someone who meets both of these criteria might
need this patch:

1. Uses x86_64 on an Intel processor
and
2. Has more than about 3GB of RAM

Thanks,

David

On Sat, 2007-02-03 at 03:09 -0500, David Moore wrote:
> Nicolas,
>
> I found some bugs in video1394 that may be the cause of your black
> screen problems with libdc1394.  Could you try the attached kernel
> patch?  I generated the patch against 2.6.19 but it should apply cleanly
> to any recent kernel since video1394 does not get changed much anymore.
>
> If this patch solves the problem for you, I would love to hear about it.


--- linux-2.6.19.x86_64/lib/swiotlb.c.orig	2007-02-03 21:20:34.000000000 -0=
500
+++ linux-2.6.19.x86_64/lib/swiotlb.c	2007-02-03 21:21:34.000000000 -0500
@@ -750,7 +750,7 @@
=20
 	for (i =3D 0; i < nelems; i++, sg++)
 		if (sg->dma_address !=3D SG_ENT_PHYS_ADDRESS(sg))
-			sync_single(hwdev, (void *) sg->dma_address,
+			sync_single(hwdev, phys_to_virt (sg->dma_address),
 				    sg->dma_length, dir, target);
 }
=20
--- linux-2.6.19.x86_64/drivers/ieee1394/video1394.c.orig	2007-02-03 01:38:=
09.000000000 -0500
+++ linux-2.6.19.x86_64/drivers/ieee1394/video1394.c	2007-02-03 02:43:35.00=
0000000 -0500
@@ -489,6 +489,8 @@
 			reset_ir_status(d, i);
 			d->buffer_status[d->buffer_prg_assignment[i]] =3D VIDEO1394_BUFFER_READ=
Y;
 			do_gettimeofday(&d->buffer_time[d->buffer_prg_assignment[i]]);
+			dma_region_sync_for_cpu (&d->dma,
+				d->buffer_prg_assignment[i] * d->buf_size, d->buf_size);
 		}
 	}
=20
@@ -1094,6 +1096,8 @@
 			DBGMSG(ohci->host->id, "Starting iso transmit DMA ctx=3D%d",
 			       d->ctx);
 			put_timestamp(ohci, d, d->last_buffer);
+			dma_region_sync_for_device (&d->dma, v.buffer * d->buf_size,
+				d->buf_size);
=20
 			/* Tell the controller where the first program is */
 			reg_write(ohci, d->cmdPtr,
@@ -1109,6 +1113,9 @@
 				      "Waking up iso transmit dma ctx=3D%d",
 				      d->ctx);
 				put_timestamp(ohci, d, d->last_buffer);
+				dma_region_sync_for_device (&d->dma, v.buffer * d->buf_size,
+					d->buf_size);
+
 				reg_write(ohci, d->ctrlSet, 0x1000);
 			}
 		}







