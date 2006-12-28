Date: Thu, 28 Dec 2006 20:26:51 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] ieee1394: sbp2: use a better wildcard for blacklist
Message-ID: <tkrat.ee19f08bfb2260cb@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=iso-8859-1; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

0x000000 could be a valid value to match against, but anything bigger
than 0xffffff cannot.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

Idea stolen from Kristian H=F8gsbergs fw-sbp2.

 drivers/ieee1394/sbp2.c |   20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

Index: linux/drivers/ieee1394/sbp2.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- linux.orig/drivers/ieee1394/sbp2.c
+++ linux/drivers/ieee1394/sbp2.c
@@ -308,6 +308,8 @@ static struct scsi_host_template sbp2_sh
 	.sdev_attrs		 =3D sbp2_sysfs_sdev_attrs,
 };
=20
+/* for match-all entries in sbp2_workarounds_table */
+#define SBP2_KV_WILDCARD 0x1000000
=20
 /*
  * List of devices with known bugs.
@@ -329,22 +331,14 @@ static const struct {
 	},
 	/* Initio bridges, actually only needed for some older ones */ {
 		.firmware_revision	=3D 0x000200,
+		.model_id		=3D SBP2_KV_WILDCARD,
 		.workarounds		=3D SBP2_WORKAROUND_INQUIRY_36,
 	},
 	/* Symbios bridge */ {
 		.firmware_revision	=3D 0xa0b800,
+		.model_id		=3D SBP2_KV_WILDCARD,
 		.workarounds		=3D SBP2_WORKAROUND_128K_MAX_TRANS,
 	},
-	/*
-	 * Note about the following Apple iPod blacklist entries:
-	 *
-	 * There are iPods (2nd gen, 3rd gen) with model_id=3D=3D0.  Since our
-	 * matching logic treats 0 as a wildcard, we cannot match this ID
-	 * without rewriting the matching routine.  Fortunately these iPods
-	 * do not feature the read_capacity bug according to one report.
-	 * Read_capacity behaviour as well as model_id could change due to
-	 * Apple-supplied firmware updates though.
-	 */
 	/* iPod 4th generation */ {
 		.firmware_revision	=3D 0x0a2700,
 		.model_id		=3D 0x000021,
@@ -1303,11 +1297,13 @@ static void sbp2_parse_unit_directory(st
=20
 	if (!(workarounds & SBP2_WORKAROUND_OVERRIDE))
 		for (i =3D 0; i < ARRAY_SIZE(sbp2_workarounds_table); i++) {
-			if (sbp2_workarounds_table[i].firmware_revision &&
+			if (sbp2_workarounds_table[i].firmware_revision !=3D
+			    SBP2_KV_WILDCARD &&
 			    sbp2_workarounds_table[i].firmware_revision !=3D
 			    (firmware_revision & 0xffff00))
 				continue;
-			if (sbp2_workarounds_table[i].model_id &&
+			if (sbp2_workarounds_table[i].model_id !=3D
+			    SBP2_KV_WILDCARD &&
 			    sbp2_workarounds_table[i].model_id !=3D ud->model_id)
 				continue;
 			workarounds |=3D sbp2_workarounds_table[i].workarounds;


--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D- =3D=3D-- =3D=3D=3D--
http://arcgraph.de/sr/




