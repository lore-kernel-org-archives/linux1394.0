Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
From: Johannes Berg <johannes@sipsolutions.net>
In-Reply-To: <43DB7080.6070508@s5r6.in-berlin.de>
References: <1138235156.10202.11.camel@localhost>
	 <43D94139.7010302@s5r6.in-berlin.de> <1138361413.5983.22.camel@localhost>
	 <43DA7498.8000703@s5r6.in-berlin.de> <1138390474.5983.63.camel@localhost>
	 <43DA82E1.1040502@s5r6.in-berlin.de>  <1138394427.20521.0.camel@localhost>
	 <1138396623.20521.9.camel@localhost> <1138397089.20521.11.camel@localhost>
	 <1138399669.20521.19.camel@localhost> <43DB5986.1090008@s5r6.in-berlin.de>
	 <1138449521.20521.38.camel@localhost> <43DB7080.6070508@s5r6.in-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-zQ+Ok3FhMarTZHxoMXG5"
Message-Id: <1138455335.20521.53.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 28 05:37:05 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--=-zQ+Ok3FhMarTZHxoMXG5
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Sat, 2006-01-28 at 14:24 +0100, Stefan Richter wrote:

> Well, config ROMs are more about the CSR architecture than FireWire=20
> architecture, and I don't know much about it either. :-)

:)

> OK. Although I don't think it would be too costly to do, it would indeed=
=20
> duplicate existing nodemgr functionality.

Well, it'd mean creating a new bus or something, since I can't plug into
the ieee1394 bus afaict.

> > Hm. Since nodemgr manages the ieee1394 bus, I don't think this is
> > possible.
>=20
> Well, as mentioned, nodemgr has two purposes so far:
>   - Fulfill bus management functions.
>   - Dispatch unit-dependent protocol drivers via Linux driver core.

Eh, I was thinking of 'manages the ieee1394 bus in the device model'
:)

> > That said, I'll abandon my patches in favour of some new node_driver
> > instead of abusing the protocol driver.
>=20
> Sounds promising. Thanks for considering this.

How about this?

diff --git a/drivers/ieee1394/nodemgr.c b/drivers/ieee1394/nodemgr.c
index fdafa21..b21a79f 100644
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
@@ -619,16 +621,12 @@ static void nodemgr_create_ud_dev_files(
 }
=20
=20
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
@@ -658,7 +656,26 @@ static int nodemgr_bus_match(struct devi
 	return 0;
 }
=20
+static int nodemgr_bus_match_ne(struct device * dev, struct device_driver =
* drv)
+{
+	struct node_entry *ne;
+
+	ne =3D container_of(dev, struct node_entry, device);
+
+	if (ne->in_limbo)
+		return 0;
+	/* do we need something like ud->ignore_driver? */
+	return 1;
+}
=20
+static int nodemgr_bus_match(struct device * dev, struct device_driver * d=
rv)
+{
+	if (dev->platform_data =3D=3D &nodemgr_ud_platform_data)
+		nodemgr_bus_match_ud(dev, drv);
+	if (dev->platform_data =3D=3D &nodemgr_ne_platform_data)
+		nodemgr_bus_match_ne(dev, drv);
+	return 0;
+}
 static void nodemgr_remove_uds(struct node_entry *ne)
 {
 	struct class_device *cdev, *next;
@@ -1138,6 +1155,19 @@ void hpsb_unregister_protocol(struct hps
 	driver_unregister(&driver->driver);
 }
=20
+int hpsb_register_node_driver(struct hpsb_node_driver *driver)
+{
+	/* in the future maybe we'll need something here,
+	 * so for now just a thin wrapper
+	 */
+	return driver_register(&driver->driver);
+}
+
+void hpsb_unregister_node_driver(struct hpsb_node_driver *driver)
+{
+	/* same */
+	driver_unregister(&driver->driver);
+}
=20
 /*
  * This function updates nodes that were present on the bus before the
diff --git a/drivers/ieee1394/nodemgr.h b/drivers/ieee1394/nodemgr.h
index 0b26616..fce24de 100644
--- a/drivers/ieee1394/nodemgr.h
+++ b/drivers/ieee1394/nodemgr.h
@@ -115,6 +115,29 @@ struct node_entry {
 	struct csr1212_csr *csr;
 };
=20
+struct hpsb_node_driver {
+	/* The name of the driver, e.g. mem1394=20
+	 * ?? I don't see where this is used for the protocol driver...
+	 * and I certainly don't use it here at the moment. */
+	const char *name;
+
+	/*
+	 * The update function is called when the node has just
+	 * survived a bus reset, i.e. it is still present on the bus.
+	 * However, it may be necessary to reestablish the connection
+	 * or login into the node again, depending on the protocol. If the
+	 * probe fails (returns non-zero), we unbind the driver from this
+	 * device.
+	 */
+	int (*update)(struct unit_directory *ud);
+
+	/* Our LDM structure */
+	struct device_driver driver;
+};
+
+int hpsb_register_node_driver(struct hpsb_node_driver *driver);
+void hpsb_unregister_node_driver(struct hpsb_node_driver *driver);
+
 struct hpsb_protocol_driver {
 	/* The name of the driver, e.g. SBP2 or IP1394 */
 	const char *name;


--=-zQ+Ok3FhMarTZHxoMXG5
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Comment: Johannes Berg (SIP Solutions)

iQIVAwUAQ9tzJaVg1VMiehFYAQJtMw//Td1Jp0HMLV3Dvxidf0lCFKPzTMNIVAOo
Hy6wth6tNSY9K8FPRv1GSg9puBSV3SDt/fOtFVcUBIOSJDlCx679wDLw8xI9FtxJ
lBqjzDRufsWVnq2zuZ1YPG1QQizXD19vLSZutk7EeYrW5GJsUzZ2/yM6iCJXV8H8
vUyPQsVVnUt8VpKdqlLusF9ooZykrbk05FeuHR3R3ocUFB5UwYDx+EWBn/X4lW9K
+cbtYlRn/O/rNsJzYUpR9F1agqSc+qOH2qfyyYwK4aFdCzP7/xVvXYeeUFS7gB0S
j8XyK6ED1NGUz5tOHgkkpHdd7fvZhpjYAW6BZAvFUkuWOx1rtUZRbtyJyJudHU+X
pRZkWEIBPXuPm/nQbMWcIuuKkPhl2Xl7H7ooR3QpPaa302JuXBxSZ3RzwnTp8PLk
kVTH1cBiaW0Y9HHgwEUv75l8ZeqtPekRQ4BRGLUopJE4H+eYFkyyBOyNoLcQfy14
4m5DNT5Sn7PdPGIA193hjbron8BAM39tuIdfsWIQZFGKHdhbWLltZdVqoguyHhfR
u+7ERSu7kRtyfl+6l/etdlODr5DjY1Hbmq/JKUEI9CS2YgarVacAH500ZwtLW3Cs
eMgyyyMxRmfnOTCP1C0sCnNzr6lovenjrtUwPiiU3iqwUrXOV/zCqwA7fYhnlknI
7SIOWz1R1WU=
=RkzD
-----END PGP SIGNATURE-----

--=-zQ+Ok3FhMarTZHxoMXG5--




