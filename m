Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
From: Johannes Berg <johannes@sipsolutions.net>
In-Reply-To: <1138397089.20521.11.camel@localhost>
References: <1138235156.10202.11.camel@localhost>
	 <43D94139.7010302@s5r6.in-berlin.de> <1138361413.5983.22.camel@localhost>
	 <43DA7498.8000703@s5r6.in-berlin.de> <1138390474.5983.63.camel@localhost>
	 <43DA82E1.1040502@s5r6.in-berlin.de>  <1138394427.20521.0.camel@localhost>
	 <1138396623.20521.9.camel@localhost>  <1138397089.20521.11.camel@localhost>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-EgXaFk4l0v/mepzZ+z8m"
Message-Id: <1138399669.20521.19.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 27 14:09:02 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--=-EgXaFk4l0v/mepzZ+z8m
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 2006-01-27 at 22:24 +0100, Johannes Berg wrote:

> [bunch of stuff]

Code is better than words, if done right, right? ;)

It compiles. I currently have no firewire devices to test this. I'm
leaving it in my tree to check once I get my new machine next week, and
will write mem1394 against this code unless there are serious
objections.

johannes

diff --git a/drivers/ieee1394/ieee1394_hotplug.h b/drivers/ieee1394/ieee139=
4_hotplug.h
index 5be70d3..bf5eeca 100644
--- a/drivers/ieee1394/ieee1394_hotplug.h
+++ b/drivers/ieee1394/ieee1394_hotplug.h
@@ -18,6 +18,15 @@
 #define IEEE1394_MATCH_MODEL_ID		0x0002
 #define IEEE1394_MATCH_SPECIFIER_ID	0x0004
 #define IEEE1394_MATCH_VERSION		0x0008
+/* matching node entries can only validly be combined
+ * with matching vendor_id, and in this case the driver's
+ * probe routine will get a struct device that is embedded
+ * in a struct node_entry, not struct unit_directory which
+ * it gets if this flag is not set.
+ * If you use both in your table, make sure that you can
+ * distinguish them! (driver_data)
+ */
+#define IEEE1394_MATCH_NODE_ENTRY	0x0010
=20
 struct ieee1394_device_id {
 	u32 match_flags;
diff --git a/drivers/ieee1394/nodemgr.c b/drivers/ieee1394/nodemgr.c
index 082c7fd..81a1be1 100644
--- a/drivers/ieee1394/nodemgr.c
+++ b/drivers/ieee1394/nodemgr.c
@@ -201,6 +201,7 @@ static void nodemgr_release_host(struct=20
 }
=20
 static int nodemgr_ud_platform_data;
+static int nodemgr_ne_platform_data;
=20
 static struct device nodemgr_dev_template_ud =3D {
 	.bus		=3D &ieee1394_bus_type,
@@ -211,6 +212,7 @@ static struct device nodemgr_dev_templat
 static struct device nodemgr_dev_template_ne =3D {
 	.bus		=3D &ieee1394_bus_type,
 	.release	=3D nodemgr_release_ne,
+	.platform_data	=3D &nodemgr_ne_platform_data,
 };
=20
 struct device nodemgr_dev_template_host =3D {
@@ -618,17 +620,12 @@ static void nodemgr_create_ud_dev_files(
 	}
 }
=20
-
-static int nodemgr_bus_match(struct device * dev, struct device_driver * d=
rv)
+static int nodemgr_bus_match_ud(struct device * dev, struct device_driver =
* drv)
 {
         struct hpsb_protocol_driver *driver;
         struct unit_directory *ud;
 	struct ieee1394_device_id *id;
=20
-	/* We only match unit directories */
-	if (dev->platform_data !=3D &nodemgr_ud_platform_data)
-		return 0;
-
 	ud =3D container_of(dev, struct unit_directory, device);
 	driver =3D container_of(drv, struct hpsb_protocol_driver, driver);
=20
@@ -636,6 +633,9 @@ static int nodemgr_bus_match(struct devi
 		return 0;
=20
         for (id =3D driver->id_table; id->match_flags !=3D 0; id++) {
+        	if (id->match_flags & IEEE1394_MATCH_NODE_ENTRY)
+        		continue;
+
                 if ((id->match_flags & IEEE1394_MATCH_VENDOR_ID) &&
                     id->vendor_id !=3D ud->vendor_id)
                         continue;
@@ -658,6 +658,46 @@ static int nodemgr_bus_match(struct devi
 	return 0;
 }
=20
+static int nodemgr_bus_match_ne(struct device * dev, struct device_driver =
* drv)
+{
+	struct hpsb_protocol_driver *driver;
+	struct node_entry *ne;
+	struct ieee1394_device_id *id;
+
+	ne =3D container_of(dev, struct node_entry, device);
+	driver =3D container_of(drv, struct hpsb_protocol_driver, driver);
+
+	/* open question: do we want/need ignore_driver here? */
+	if (ne->in_limbo /* && ne->ignore_driver */)
+		return 0;
+
+	for (id =3D driver->id_table; id->match_flags !=3D 0; id++) {
+		if (!(id->match_flags & IEEE1394_MATCH_NODE_ENTRY))
+			continue;
+
+		if ((id->match_flags & IEEE1394_MATCH_VENDOR_ID) &&
+		    id->vendor_id !=3D ne->vendor_id)
+			continue;
+		return 1;
+	}
+
+	return 0;
+}
+
+static int nodemgr_bus_match(struct device * dev, struct device_driver * d=
rv)
+{
+
+	if (dev->platform_data =3D=3D &nodemgr_ne_platform_data) {
+		return nodemgr_bus_match_ne(dev, drv);
+	}
+=09
+	if (dev->platform_data =3D=3D &nodemgr_ud_platform_data) {
+		return nodemgr_bus_match_ud(dev, drv);
+	}
+
+	return 0;
+}
+
=20
 static void nodemgr_remove_uds(struct node_entry *ne)
 {
diff --git a/include/linux/mod_devicetable.h b/include/linux/mod_devicetabl=
e.h
index 7b08c11..283797b 100644
--- a/include/linux/mod_devicetable.h
+++ b/include/linux/mod_devicetable.h
@@ -26,6 +26,7 @@ struct pci_device_id {
 #define IEEE1394_MATCH_MODEL_ID		0x0002
 #define IEEE1394_MATCH_SPECIFIER_ID	0x0004
 #define IEEE1394_MATCH_VERSION		0x0008
+#define IEEE1394_MATCH_NODE_ENTRY	0x0010
=20
 struct ieee1394_device_id {
 	__u32 match_flags;


--=-EgXaFk4l0v/mepzZ+z8m
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Comment: Johannes Berg (SIP Solutions)

iQIVAwUAQ9qZsqVg1VMiehFYAQIvNA/+M+WUHnCS0qGzoRcuX8aXRD1KBHDFdl3S
9wSo0BbM9H8OxqAjczcOZjFeOQF+vAwkMT6FL9UrWbqWWhYgHwmpDePo6rCHFhRL
j0X9irz6SUm0CG3NnjTnJz/AQ+VLv2X22El6U6Oh33AvH+NA4WrRVc1iqJ0x6x4a
whk9BG9EEe5HzUZfoitxEeagez4VNf44+k8UDkjHGwPOhgS1f8lXUCjXV130s/w+
5jlWxS9yX1RCNqNAuiTozYTwYaQ6Z+tTnf5VYcpsRIDFNUfJh85YvoU/DcLShwt6
lgJwz9Htwyf+aQpWVth4BkiaD9LJCyBa1HhUWXtDaTbcIzCu5eqYWvjDQH4FB7z9
s4Q+58ePnzbJq/df66/B7wMjt9vEFvMImU939DStKQSQNDzTi0v87V7V3O36c0NO
NGmSiP3I3MU23rVQV92OOCme09HfG5C+b82AeCkWWsYy2BhYzPFC6816VJ2zbYRW
ruEZFcBG5Mle6AWw8WjjZMZjX8ern367tM2w2joQOZiPXaZHrYV2vnD4HQjqi5g+
oN4NAS0U81mIAyiBKJoJREspQFrD8Sjip08fH7VQHOvmNfNQR3EnRQj0/VV33Fqm
HOfdQYz8MQXO++yORbcaHurU4OpPYHJRPtJoAtdggOLrGJdjJPpAy8q2Z9ckpK3e
M3xkCY70NuA=
=/Uer
-----END PGP SIGNATURE-----

--=-EgXaFk4l0v/mepzZ+z8m--




