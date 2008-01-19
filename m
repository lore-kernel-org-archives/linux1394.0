Message-ID: <47916B89.2060900@redhat.com>
Date: Fri, 18 Jan 2008 22:16:25 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: [PATCH] increase login orb reply timeout
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enig5ED327170E0CCCEFC98E46B9"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig5ED327170E0CCCEFC98E46B9
Content-Type: multipart/mixed; boundary="------------000208050003040609060005"

This is a multi-part message in MIME format.
--------------000208050003040609060005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

The old ieee1394 stack had a login orb reply timeout value of 20s. The juju
firewire stack has a value of 2s for all management orbs. The short timeout
doesn't leave time for a fair number of devices to reply to login requests,
particularly when plugged in before they're powered up. Simply increasing t=
he
login timeout in the juju firewire stack gets a fair number of devices work=
ing
much more reliably.

Note that per the spb2 spec, section 7.4.8, its possible for a device's con=
fig
 rom to specify a timeout value, but upon inspection, most devices don't
provide one, so we won't really buy much by spending the cycles to look for=
 it
and validate it versus having reasonable timeouts we specify ourselves. If
anyone comes up with a device that takes longer than 20 seconds for login, =
and
it says to expect that in its config rom, we should definitely revisit, but
until then, probably not worth the effort.

--=20
Jarod Wilson
jwilson@redhat.com


--------------000208050003040609060005
Content-Type: text/x-patch;
 name="firewire-increase-login-orb-timeout.patch"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline;
	filename="firewire-increase-login-orb-timeout.patch"

Increase (and rename) the management orb reply timeout value
to 20s to match that of the old firewire stack. 2s simply didn't
give many devices enough time to spin up and reply.

Also add note re: the lack of mgt_ORB_timeout handling, as some
devices *can* specify a timeout in their config rom, but most
don't, so bothering to check really doesn't buy us much.

Signed-off-by: Jarod Wilson <jwilson@redhat.com>

 drivers/firewire/fw-sbp2.c |   17 ++++++++++++++---
 1 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/firewire/fw-sbp2.c b/drivers/firewire/fw-sbp2.c
index 9040417..ff0d2c3 100644
--- a/drivers/firewire/fw-sbp2.c
+++ b/drivers/firewire/fw-sbp2.c
@@ -150,9 +150,17 @@ struct sbp2_target {
 	struct list_head lu_list;
 };
=20
-#define SBP2_MAX_SG_ELEMENT_LENGTH	0xf000
+/*
+ * Per section 7.4.8 of the SBP-2 spec, a mgt_ORB_timeout value
+ * can be provided in a config rom, but usually isn't. A high
+ * timeout value really only matters on initial login, where we'll
+ * just use 20s rather than hassling with reading the config rom,
+ * since it really wouldn't buy us much.
+ */
+#define SBP2_LOGIN_ORB_TIMEOUT		20000	/* Timeout in ms */
 #define SBP2_ORB_TIMEOUT		2000	/* Timeout in ms */
 #define SBP2_ORB_NULL			0x80000000
+#define SBP2_MAX_SG_ELEMENT_LENGTH	0xf000
=20
 #define SBP2_DIRECTION_TO_MEDIA		0x0
 #define SBP2_DIRECTION_FROM_MEDIA	0x1
@@ -487,6 +495,7 @@ sbp2_send_management_orb(struct sbp2_logical_unit *lu=
, int node_id,
 {
 	struct fw_device *device =3D fw_device(lu->tgt->unit->device.parent);
 	struct sbp2_management_orb *orb;
+	unsigned int timeout;
 	int retval =3D -ENOMEM;
=20
 	orb =3D kzalloc(sizeof(*orb), GFP_ATOMIC);
@@ -517,7 +526,9 @@ sbp2_send_management_orb(struct sbp2_logical_unit *lu=
, int node_id,
 		orb->request.misc |=3D
 			MANAGEMENT_ORB_EXCLUSIVE(sbp2_param_exclusive_login) |
 			MANAGEMENT_ORB_RECONNECT(0);
-	}
+		timeout =3D SBP2_LOGIN_ORB_TIMEOUT;
+	} else
+		timeout =3D SBP2_ORB_TIMEOUT;
=20
 	fw_memcpy_to_be32(&orb->request, &orb->request, sizeof(orb->request));
=20
@@ -534,7 +545,7 @@ sbp2_send_management_orb(struct sbp2_logical_unit *lu=
, int node_id,
 		      lu->tgt->management_agent_address);
=20
 	wait_for_completion_timeout(&orb->done,
-				    msecs_to_jiffies(SBP2_ORB_TIMEOUT));
+				    msecs_to_jiffies(timeout));
=20
 	retval =3D -EIO;
 	if (sbp2_cancel_orbs(lu) =3D=3D 0) {

--------------000208050003040609060005--

--------------enig5ED327170E0CCCEFC98E46B9
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (GNU/Linux)
Comment: Using GnuPG with Fedora - http://enigmail.mozdev.org

iD8DBQFHkWuJtO+bni+75QMRAtKaAKCCliEX9M8W3Klp7RnITeytL5PIewCfd2Sm
jqDXuYCSPhoc52b5Di6tLvI=
=u0U1
-----END PGP SIGNATURE-----

--------------enig5ED327170E0CCCEFC98E46B9--



