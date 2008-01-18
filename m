Message-ID: <479110E1.3090406@redhat.com>
Date: Fri, 18 Jan 2008 15:49:37 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: [PATCH] increase management orb reply timeout value
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enig3B5F4CA0293082717817F8E4"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig3B5F4CA0293082717817F8E4
Content-Type: multipart/mixed; boundary="------------010900070505000205020005"

This is a multi-part message in MIME format.
--------------010900070505000205020005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

The old ieee1394 stack had a management orb reply timeout value of 20s. The
new stack has a value of 2s. The short timeout doesn't leave time for a fair
number of devices to reply to login requests, particularly when plugged in
before they're powered up. Simply increasing the limit in the new firewire
stack gets a fair number of devices working much more reliably.

Note that per the spb2 spec, section 7.4.8, its possible for a device's con=
fig
 rom to specify a timeout value, but upon inspection, most devices don't, so
we won't really buy much by spending the cycles to look for it and validate=
 it
versus having a reasonable timeout we specify ourselves. If anyone comes up
with a device that takes longer than 20 seconds for login, and it says to
expect that in its config rom, we should definitely revisit, but until then,
probably not worth the effort.

--=20
Jarod Wilson
jwilson@redhat.com


--------------010900070505000205020005
Content-Type: text/x-patch;
 name="firewire-increase-orb-timeout.patch"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline;
 filename="firewire-increase-orb-timeout.patch"

Increase (and rename) the management orb reply timeout value
to 20s to match that of the old firewire stack. 2s simply didn't
give many devices enough time to spin up and reply.

Also add note re: the lack of mgt_ORB_timeout handling, as some
devices *can* specify a timeout in their config rom, but most
don't, so bothering to check really doesn't buy us much.

Signed-off-by: Jarod Wilson <jwilson@redhat.com>

 drivers/firewire/fw-sbp2.c |   12 +++++++++---
 1 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/firewire/fw-sbp2.c b/drivers/firewire/fw-sbp2.c
index 9040417..24d8044 100644
--- a/drivers/firewire/fw-sbp2.c
+++ b/drivers/firewire/fw-sbp2.c
@@ -150,9 +150,15 @@ struct sbp2_target {
 	struct list_head lu_list;
 };
=20
-#define SBP2_MAX_SG_ELEMENT_LENGTH	0xf000
-#define SBP2_ORB_TIMEOUT		2000	/* Timeout in ms */
+/*
+ * Per section 7.4.8 of the SBP-2 spec, an mgt_ORB_timeout value
+ * can be provided in some config roms, but usually isn't, so we
+ * just use 20s rather than hassling with it, since we won't buy
+ * anything except on devices with disgustingly long timeouts.
+ */
+#define SBP2_MGT_ORB_TIMEOUT		20000	/* Timeout in ms */
 #define SBP2_ORB_NULL			0x80000000
+#define SBP2_MAX_SG_ELEMENT_LENGTH	0xf000
=20
 #define SBP2_DIRECTION_TO_MEDIA		0x0
 #define SBP2_DIRECTION_FROM_MEDIA	0x1
@@ -534,7 +540,7 @@ sbp2_send_management_orb(struct sbp2_logical_unit *lu=
, int node_id,
 		      lu->tgt->management_agent_address);
=20
 	wait_for_completion_timeout(&orb->done,
-				    msecs_to_jiffies(SBP2_ORB_TIMEOUT));
+				    msecs_to_jiffies(SBP2_MGT_ORB_TIMEOUT));
=20
 	retval =3D -EIO;
 	if (sbp2_cancel_orbs(lu) =3D=3D 0) {

--------------010900070505000205020005--

--------------enig3B5F4CA0293082717817F8E4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (GNU/Linux)
Comment: Using GnuPG with Fedora - http://enigmail.mozdev.org

iD8DBQFHkRDhtO+bni+75QMRAleMAJ9BKuUKCxYbO1XKJC/iqKL1a5N3JwCeMB6y
RVt7jMg4V7XDiwV4uuncSwU=
=YfcV
-----END PGP SIGNATURE-----

--------------enig3B5F4CA0293082717817F8E4--



