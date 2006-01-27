Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
From: Johannes Berg <johannes@sipsolutions.net>
In-Reply-To: <43D94139.7010302@s5r6.in-berlin.de>
References: <1138235156.10202.11.camel@localhost>
	 <43D94139.7010302@s5r6.in-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-3iPfhg026HTzcVRMeMwc"
Message-Id: <1138386782.5983.50.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 27 10:34:02 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--=-3iPfhg026HTzcVRMeMwc
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Here's an updated patch addressing many of the comments (hopefully all).
I don't like moving the initialisation in since that means this function
needs an extra parameter etc. There must be a reason that we have
cdev_init and cdev_add and not cdev_init_and_add, this function just
wraps cdev_add.

I also updated the number of minors to 64.

diff --git a/drivers/ieee1394/ieee1394_core.c b/drivers/ieee1394/ieee1394_c=
ore.c
index 25ef5a8..19d15ce 100644
--- a/drivers/ieee1394/ieee1394_core.c
+++ b/drivers/ieee1394/ieee1394_core.c
@@ -29,10 +29,12 @@
 #include <linux/interrupt.h>
 #include <linux/module.h>
 #include <linux/moduleparam.h>
+#include <linux/bitmap.h>
 #include <linux/bitops.h>
 #include <linux/kdev_t.h>
 #include <linux/skbuff.h>
 #include <linux/suspend.h>
+#include <linux/cdev.h>
=20
 #include <asm/byteorder.h>
 #include <asm/semaphore.h>
@@ -1053,9 +1055,14 @@ static int hpsbpkt_thread(void *__hi)
 	complete_and_exit(&khpsbpkt_complete, 0);
 }
=20
+/* used further below, but needs to be here for initialisation */
+static spinlock_t used_minors_lock;
+
 static int __init ieee1394_init(void)
 {
 	int i, ret;
+=09
+	spin_lock_init(&used_minors_lock);
=20
 	skb_queue_head_init(&hpsbpkt_queue);
=20
@@ -1197,6 +1204,42 @@ static void __exit ieee1394_cleanup(void
 module_init(ieee1394_init);
 module_exit(ieee1394_cleanup);
=20
+/* dynamic minor allocation functions */
+static DECLARE_BITMAP(used_minors, IEEE1394_MINOR_DYNAMIC_COUNT);
+
+int hpsb_cdev_add(struct cdev *chardev)
+{
+	int minor, ret;
+
+	spin_lock(&used_minors_lock);
+	minor =3D find_first_zero_bit(used_minors, IEEE1394_MINOR_DYNAMIC_COUNT);
+	if (minor >=3D IEEE1394_MINOR_DYNAMIC_COUNT) {
+		spin_unlock(&used_minors_lock);
+		return -ENODEV;
+	}
+	set_bit(minor, used_minors);
+	spin_unlock(&used_minors_lock);
+
+	minor +=3D IEEE1394_MINOR_DYNAMIC_FIRST;
+	ret =3D cdev_add(chardev, MKDEV(IEEE1394_MAJOR, minor), 1);
+	if (unlikely(!ret)) {
+		spin_lock(&used_minors_lock);
+		clear_bit(minor-IEEE1394_MINOR_DYNAMIC_FIRST, used_minors);
+		spin_unlock(&used_minors_lock);
+	}
+	return ret;
+}
+
+void hpsb_cdev_del(struct cdev *chardev)
+{
+	if (unlikely(MAJOR(chardev->dev) !=3D IEEE1394_MAJOR))
+		return;
+	cdev_del(chardev);
+	spin_lock(&used_minors_lock);
+	clear_bit(MINOR(chardev->dev) - IEEE1394_MINOR_DYNAMIC_FIRST, used_minors=
);
+	spin_unlock(&used_minors_lock);
+}
+
 /* Exported symbols */
=20
 /** hosts.c **/
@@ -1219,6 +1262,8 @@ EXPORT_SYMBOL(hpsb_selfid_complete);
 EXPORT_SYMBOL(hpsb_packet_sent);
 EXPORT_SYMBOL(hpsb_packet_received);
 EXPORT_SYMBOL_GPL(hpsb_disable_irm);
+EXPORT_SYMBOL_GPL(hpsb_cdev_add);
+EXPORT_SYMBOL_GPL(hpsb_cdev_del);
 #ifdef CONFIG_IEEE1394_EXPORT_FULL_API
 EXPORT_SYMBOL(hpsb_send_phy_config);
 EXPORT_SYMBOL(hpsb_send_packet_and_wait);
diff --git a/drivers/ieee1394/ieee1394_core.h b/drivers/ieee1394/ieee1394_c=
ore.h
index 3f4bfd5..a00533c 100644
--- a/drivers/ieee1394/ieee1394_core.h
+++ b/drivers/ieee1394/ieee1394_core.h
@@ -186,19 +186,38 @@ void hpsb_packet_received(struct hpsb_ho
  * 171:0-255, the various drivers must then cdev_add() their cdev
  * objects to handle their respective sub-regions.
  *
+ * Alternatively, drivers may use a dynamic minor number character
+ * device by using the functions hpsb_cdev_add and hpsb_cdev_del.
+ * hpsb_cdev_add requires an initialised struct cdev and will add
+ * it with cdev_add() automatically, reserving a new minor number
+ * for the new device (unless cdev_add() fails). It returns the
+ * status of cdev_add(), or -ENODEV if no minor could be allocated.
+ *=20
+ * Currently 64 minor numbers are reserved for that, if necessary
+ * this number can be increased by simply adjusting the constant
+ * IEEE1394_MINOR_DYNAMIC_FIRST.
+ *
  * Minor device number block allocations:
  *
  * Block 0  (  0- 15)  raw1394
  * Block 1  ( 16- 31)  video1394
  * Block 2  ( 32- 47)  dv1394
  *
- * Blocks 3-14 free for future allocation
+ * Blocks 3-10 free for future allocation
  *
+ * Block 11 (176-191)  dynamic allocation region
+ * Block 12 (192-207)  dynamic allocation region
+ * Block 13 (208-223)  dynamic allocation region
+ * Block 14 (224-239)  dynamic allocation region
  * Block 15 (240-255)  reserved for drivers under development, etc.
  */
=20
 #define IEEE1394_MAJOR			 171
=20
+#define IEEE1394_MINOR_DYNAMIC_FIRST	176
+#define IEEE1394_MINOR_DYNAMIC_LAST	239
+#define IEEE1394_MINOR_DYNAMIC_COUNT	(IEEE1394_MINOR_DYNAMIC_LAST-IEEE1394=
_MINOR_DYNAMIC_FIRST+1)
+
 #define IEEE1394_MINOR_BLOCK_RAW1394	   0
 #define IEEE1394_MINOR_BLOCK_VIDEO1394	   1
 #define IEEE1394_MINOR_BLOCK_DV1394	   2
@@ -216,6 +235,11 @@ static inline unsigned char ieee1394_fil
 	return file->f_dentry->d_inode->i_cindex;
 }
=20
+/* add a dynamic ieee1394 device */
+int hpsb_cdev_add(struct cdev *chardev);
+/* remove a dynamic ieee1394 device */
+void hpsb_cdev_del(struct cdev *chardev);
+
 extern int hpsb_disable_irm;
=20
 /* Our sysfs bus entry */


--=-3iPfhg026HTzcVRMeMwc
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Comment: Johannes Berg (SIP Solutions)

iQIVAwUAQ9pnXKVg1VMiehFYAQKF0w//RO14J+L36Ii+apaNvhJodG9Pk7Ei0zCf
kDqEmf8Nrg4PuoWsXBPnAWYoTIodoR5Wj1AIYtbqnrFe8c9O2SvJl1Zl4GF42sPp
6eUINz+XUT9ElRIXSl8F3Dt3VAwoc/jQc6HSFjDQmjSUxfPLCA4MUcxELnLwIE0P
zzMMHjFkWH8fQNOpKNy1RzczX2LVC8WceHmhRYPgkqAbAdXZGOocQDOe5ArJ5itL
RLTWFQEns5nqSnZ3L11dHWDN7Wg5tIZK4URwn0NK6Kd0TyDwNL4meqt9LHWYOpmI
QWm4UeUAej9qfoeRw9CvCZEiOhP/tRAmoqGeIhhbdyVXobB1KmBxnVZ6BSfmAaQB
TBLA1KzH4tkPjVjPSp/nHaGa5jZZBR1WaUzrgWhUishHOEZDUtOzhAtl2d9qubYV
Nd+Y5gzywxOafeod7kAzy09B/Fxcq6qPwm1NIqPCI13ZdeGYX7KWtlwJE3XobSvy
DNOE4/ltYq1pwdgocEy3LvLUwC53sJTFR0iEdY8/fBYqnaipg9uz/9+68ONepZVB
MK2PmTPDKIyDvSfP+8WEORr6jH+CN6Bfv/ndW+yCtyXmv4J0egjLWQgty2gcATcU
q7tt2fmXNQH9vVtTI1VbOua1MO4OYbT6Kv13WmthNM0Zzpv0tiUAxXJ3RDNuFSig
oTIVs75Zlng=
=rS49
-----END PGP SIGNATURE-----

--=-3iPfhg026HTzcVRMeMwc--




