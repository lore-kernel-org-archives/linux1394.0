Subject: video1394.c patch
From: Darius Burschka <burschka@cs.jhu.edu>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature";
	boundary="=-4rCzgLen8XZJNjbD9cYd"
Message-Id: <1037238004.17947.15.camel@jobber>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 13 17:41:02 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=-4rCzgLen8XZJNjbD9cYd
Content-Type: multipart/mixed; boundary="=-VUNGpu/y4MjPsHn6zmKK"

--=-VUNGpu/y4MjPsHn6zmKK
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi,

could someone add the following patch to the video1394.c kernel module?
The VIDEO1394_LISTEN_POLL_BUFFER ioctl-call was never fully implemented,
but it is pretty usefull for vision systems to check the availability of
a new image buffer. In the current version, the driver just waits in the
ioctl() until a new frame is received....

We use it in one of our XVision versions and it would just make our life
easier not to patch each new version of the kernel. It is really usefull
in tracking appplications.  The supplied patch is for the
kernel-2.4.18-17.8.0 from RedHat 8.0. I lost track of the CVS
repository, so this is the best that I can provide...

The usage is pretty simple

-----------------------------------------

struct video1394_wait w_descr;
w_descr.channel=3Dv_mmap.channel;
w_descr.buffer=3Dbuffer_id;

if(!ioctl(fd,VIDEO1394_LISTEN_POLL_BUFFER,&w_descr)) //buffer free?
{
   // update frame references to new frame
}
else
{
   // reuse the old information
}


-------------------

Darius

--=20
------------------------------------------------------------------
The only person who always got his work done by Friday was Robinson
Crusoe.

Darius Burschka                  Computational Interaction and
Phone: (410) 516-4662            Robotics Laboratory (CIRL)
http://www.cs.jhu.edu/~burschka  Dept. of Computer Science, JHU

--=-VUNGpu/y4MjPsHn6zmKK
Content-Disposition: attachment; filename=patch.video1394
Content-Type: text/plain; name=patch.video1394; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

--- video1394.c	2002-11-13 20:24:47.000000000 -0500
+++ video1394.c.new	2002-11-13 20:23:19.000000000 -0500
@@ -1036,24 +1036,6 @@
 	=09
 	}
 	case VIDEO1394_LISTEN_POLL_BUFFER:
-	{
-	  struct video1394_wait v;
-	  struct dma_iso_ctx *d;
-	  int i,f_flag=3D0;
-
-   	  if(copy_from_user(&v, (void *)arg, sizeof(v)))
-			return -EFAULT;
-          d =3D find_ctx(&ctx->context_list, ISO_RECEIVE, v.channel);
-	  if ((v.buffer<0) || (v.buffer>d->num_desc)) {
-			PRINT(KERN_ERR, ohci->id,=20
-			      "Buffer %d out of range",v.buffer);
-			return -EFAULT;
-	  }
-	  spin_lock_irqsave(&d->lock, flags);
-	  f_flag =3D(d->buffer_status[v.buffer]!=3DVIDEO1394_BUFFER_QUEUED);
- 	  spin_unlock_irqrestore(&d->lock, flags);
-	  return f_flag?0:-EFAULT;
-	}
 	case VIDEO1394_LISTEN_WAIT_BUFFER:
 	{
 		struct video1394_wait v;

--=-VUNGpu/y4MjPsHn6zmKK--

--=-4rCzgLen8XZJNjbD9cYd
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.0.7 (GNU/Linux)

iD8DBQA90v7zyE1zcYAPTUsRApq6AJsG36K0rU7Y3Zfpd0j/6thwKxDnQgCfStXJ
9Wa5UhPFNGbL3eHPJXj3mDA=
=WXW6
-----END PGP SIGNATURE-----

--=-4rCzgLen8XZJNjbD9cYd--




