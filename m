From: Jarod Wilson <jwilson@redhat.com>
Subject: [PATCH] firewire: fw-sbp2 should use device's Reconnect_Timeout
Date: Tue, 4 Mar 2008 14:22:59 -0500
MIME-Version: 1.0
Message-Id: <200803041422.59490.jwilson@redhat.com>
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Many SBP-2 targets provide a reconnect timeout entry in their
config rom, and per section 8.3 of the SBP-2 specification, we
should wait max_reconnect_hold + 1 seconds for reply to a reconnect
management operation request block. The most common value I've seen
specified is 3 seconds, which means a 4 second timeout, vs. the
current 2 second timeout for all non-login orbs. This change should
increase the frequency with which reconnect attempts succeed, meaning
we don't have to do the whole logout/login process as often when
re-establishing connection to a device after a bus reset.

Signed-off-by: Jarod Wilson <jwilson@redhat.com>
---

 drivers/firewire/fw-sbp2.c |   21 +++++++++++++++++++--
 1 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/firewire/fw-sbp2.c b/drivers/firewire/fw-sbp2.c
index d6d62c6..6ae6998 100644
--- a/drivers/firewire/fw-sbp2.c
+++ b/drivers/firewire/fw-sbp2.c
@@ -158,6 +158,7 @@ struct sbp2_target {
 	int address_high;
 	unsigned int workarounds;
 	unsigned int mgt_orb_timeout;
+	unsigned int max_reconnect_hold;
 
 	int dont_block;	/* counter for each logical unit */
 	int blocked;	/* ditto */
@@ -177,6 +178,7 @@ struct sbp2_target {
 /* Unit directory keys */
 #define SBP2_CSR_UNIT_CHARACTERISTICS	0x3a
 #define SBP2_CSR_FIRMWARE_REVISION	0x3c
+#define SBP2_CSR_RECONNECT_TIMEOUT	0x3d
 #define SBP2_CSR_LOGICAL_UNIT_NUMBER	0x14
 #define SBP2_CSR_LOGICAL_UNIT_DIRECTORY	0xd4
 
@@ -538,14 +540,24 @@ sbp2_send_management_orb(struct sbp2_logical_unit *lu, 
int node_id,
 	orb->request.status_fifo.low  =
 		cpu_to_be32(lu->address_handler.offset);
 
-	if (function == SBP2_LOGIN_REQUEST) {
+	switch (function) {
+
+	case SBP2_LOGIN_REQUEST:
 		/* Ask for 2^2 == 4 seconds reconnect grace period */
 		orb->request.misc |= cpu_to_be32(
 			MANAGEMENT_ORB_RECONNECT(2) |
 			MANAGEMENT_ORB_EXCLUSIVE(sbp2_param_exclusive_login));
 		timeout = lu->tgt->mgt_orb_timeout;
-	} else {
+		break;
+
+	case SBP2_RECONNECT_REQUEST:
+		/* Per section 8.3 of the SBP-2 spec. Convert to msecs. */
+		timeout = (lu->tgt->max_reconnect_hold + 1) * 1000U;
+		break;
+
+	default:
 		timeout = SBP2_ORB_TIMEOUT;
+		break;
 	}
 
 	init_completion(&orb->done);
@@ -1000,6 +1012,11 @@ static int sbp2_scan_unit_dir(struct sbp2_target *tgt, 
u32 *directory,
 					  tgt->mgt_orb_timeout / 1000);
 			break;
 
+		case SBP2_CSR_RECONNECT_TIMEOUT:
+			/* SBP-2 spec, section 7.4.9, value in 1s units */
+			tgt->max_reconnect_hold = (unsigned int) value;
+			break;
+
 		case SBP2_CSR_LOGICAL_UNIT_NUMBER:
 			if (sbp2_add_logical_unit(tgt, value) < 0)
 				return -ENOMEM;

-- 
Jarod Wilson
jwilson@redhat.com



