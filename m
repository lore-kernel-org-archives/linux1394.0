From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH] firewire: fw-sbp2 should use device's Reconnect_Timeout
Date: Tue, 4 Mar 2008 16:09:02 -0500
References: <200803041422.59490.jwilson@redhat.com>
	<47CDAD6C.1060206@s5r6.in-berlin.de>
In-Reply-To: <47CDAD6C.1060206@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200803041609.02148.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tuesday 04 March 2008 03:13:32 pm Stefan Richter wrote:
> Jarod Wilson wrote:
> > Many SBP-2 targets provide a reconnect timeout entry in their
> > config rom, and per section 8.3 of the SBP-2 specification, we
> > should wait max_reconnect_hold + 1 seconds for reply to a reconnect
> > management operation request block.
>
> No, the meaning is a bit different.  max_reconnect_hold (in the config
> ROM, as per clause 7.4.9) merely says what the upper bound of
> reconnect_hold is.  reconnect_hold (in the login response, as per clause
> 5.1.3.1) says how long a target will keep login credentials stored after
> a bus reset.
>
> Clauses 5.1.3.1 and 8.3 effectively say that the only things accepted by
> the target during the time between bus reset and reconnect_hold timeout are
>    - reconnect request from the previously logged in initiator,
>    - nonexclusive login request from other initiators if supported and
>      permitted by the previously logged in initiator.
>
> IOW it's not that the requester of reconnect is required to wait
> reconnect_hold for reconnect status.  Not at all.  Instead, the
> requester should wait mgt_ORB_timeout * 500ms for reconnect status after
> sending a reconnect request.
>
> So, reconnect_hold is a requirement for when to _send_ a reconnect
> request, and max_reconnect_hold is a fairly uninteresting upper bound of
> reconnect_hold.

Ah, okay, so I completely misinterpreted what that was for. :)


> According to the spec, "timeout = lu->tgt->mgt_orb_timeout" would be the
> correct thing to do in all cases.
>
> I suggest we indeed use mgt_orb_timeout in all cases --- after having
> implemented
>    - either multithreaded login/ inquiry/ reconnect/ relogin,
>    - or further split up login/ reconnect/ relogin jobs
> in order to not delay work for other targets while waiting for status
> from a slow target.

+1

> This aside, did you see targets send reconnect status more than 2
> seconds ( = SBP2_ORB_TIMEOUT) after the driver sent the reconnect request?

I do have several cases logged where its between 3 and 5 seconds that elapsed 
between the bus reset being logged and the successful reconnect attempt being 
logged. Perhaps something more like the patch inlined at the end in the 
interim, until we can properly/safely use the config rom's timeout value for 
all management orbs?

> That's the only part of the patch which I agree with.  :-)

Heh, at least I got something right...


 drivers/firewire/fw-sbp2.c |   15 +++++++++++++--
 1 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/firewire/fw-sbp2.c b/drivers/firewire/fw-sbp2.c
index d6d62c6..da315cf 100644
--- a/drivers/firewire/fw-sbp2.c
+++ b/drivers/firewire/fw-sbp2.c
@@ -170,6 +170,7 @@ struct sbp2_target {
  */
 #define SBP2_MIN_LOGIN_ORB_TIMEOUT	5000U	/* Timeout in ms */
 #define SBP2_MAX_LOGIN_ORB_TIMEOUT	40000U	/* Timeout in ms */
+#define SBP2_MAX_RECONNECT_ORB_TIMEOUT	6000U	/* Timeout in ms */
 #define SBP2_ORB_TIMEOUT		2000U	/* Timeout in ms */
 #define SBP2_ORB_NULL			0x80000000
 #define SBP2_MAX_SG_ELEMENT_LENGTH	0xf000
@@ -538,14 +539,24 @@ sbp2_send_management_orb(struct sbp2_logical_unit *lu, 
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
+		timeout = min(SBP2_MAX_RECONNECT_ORB_TIMEOUT,
+			      lu->tgt->mgt_orb_timeout);
+		break;
+
+	default:
 		timeout = SBP2_ORB_TIMEOUT;
+		break;
 	}
 
 	init_completion(&orb->done);


-- 
Jarod Wilson
jwilson@redhat.com



