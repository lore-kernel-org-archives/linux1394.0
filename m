From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH 2/2 update] firewire: fw-sbp2: set dual-phase cycle_limit
Date: Thu, 6 Mar 2008 00:30:22 -0500
References: <200803060015.40357.jwilson@redhat.com>
	<200803060018.12937.jwilson@redhat.com>
In-Reply-To: <200803060018.12937.jwilson@redhat.com>
MIME-Version: 1.0
Message-Id: <200803060030.22754.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Thursday 06 March 2008 12:18:12 am Jarod Wilson wrote:
> Try to write dual-phase retry protocol limits to BUSY_TIMEOUT register.
> - The dual-phase retry protocol is optional to implement, and if not
>   supported, writes to the dual-phase portion of the register will be
>   ignored. We try to write the original 1394-1995 default here.
> - In the case of devices that are also SBP-3-compliant, all writes are
>   ignored, as the register is read-only, but contains single-phase retry of
>   15, which is what we're trying to set for all SBP-2 device anyway, so
> this write attempt is safe and yields more consistent behavior for all
> devices.
>
> See section 8.3.2.3.5 of the 1394-1995 spec, section 6.2 of the SBP-2 spec,
> and section 6.4 of the SBP-3 spec for further details.
>
> Signed-off-by: Jarod Wilson <jwilson@redhat.com>
> ---

Update 1: fixed stupid mistake from hand-edited comment block and set the correct [PATCH 2/2] in subject.

---

Try to write dual-phase retry protocol limits to BUSY_TIMEOUT register.
- The dual-phase retry protocol is optional to implement, and if not 
  supported, writes to the dual-phase portion of the register will be
  ignored. We try to write the original 1394-1995 default here.
- In the case of devices that are also SBP-3-compliant, all writes are 
  ignored, as the register is read-only, but contains single-phase retry of
  15, which is what we're trying to set for all SBP-2 device anyway, so this
  write attempt is safe and yields more consistent behavior for all devices.

See section 8.3.2.3.5 of the 1394-1995 spec, section 6.2 of the SBP-2 spec,
and section 6.4 of the SBP-3 spec for further details.

Signed-off-by: Jarod Wilson <jwilson@redhat.com>
---

 drivers/firewire/fw-sbp2.c |   22 +++++++++++++++++++---
 1 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/firewire/fw-sbp2.c b/drivers/firewire/fw-sbp2.c
index 05559bb..5adb38c 100644
--- a/drivers/firewire/fw-sbp2.c
+++ b/drivers/firewire/fw-sbp2.c
@@ -174,7 +174,8 @@ struct sbp2_target {
 #define SBP2_ORB_TIMEOUT		2000U	/* Timeout in ms */
 #define SBP2_ORB_NULL			0x80000000
 #define SBP2_MAX_SG_ELEMENT_LENGTH	0xf000
-#define SBP2_RETRY_LIMIT		0xf
+#define SBP2_RETRY_LIMIT		0xf		/* 15 retries */
+#define SBP2_CYCLE_LIMIT		(0xc8 << 12)	/* 200 125us cycles */
 
 /* Unit directory keys */
 #define SBP2_CSR_UNIT_CHARACTERISTICS	0x3a
@@ -822,6 +823,22 @@ complete_set_busy_timeout(struct fw_card *card, int rcode,
 	complete(done);
 }
 
+/*
+ * Write retransmit retry values into the BUSY_TIMEOUT register.
+ * - The single-phase retry protocol is supported by all SBP-2 devices, but the
+ *   default retry_limit value is 0 (i.e. never retry transmission). We write a
+ *   saner value after logging into the device.
+ * - The dual-phase retry protocol is optional to implement, and if not
+ *   supported, writes to the dual-phase portion of the register will be
+ *   ignored. We try to write the original 1394-1995 default here.
+ * - In the case of devices that are also SBP-3-compliant, all writes are
+ *   ignored, as the register is read-only, but contains single-phase retry of
+ *   15, which is what we're trying to set for all SBP-2 device anyway, so this
+ *   write attempt is safe and yields more consistent behavior for all devices.
+ *
+ * See section 8.3.2.3.5 of the 1394-1995 spec, section 6.2 of the SBP-2 spec,
+ * and section 6.4 of the SBP-3 spec for further details.
+ */
 static void sbp2_set_busy_timeout(struct sbp2_logical_unit *lu)
 {
 	struct fw_device *device = fw_device(lu->tgt->unit->device.parent);
@@ -829,8 +846,7 @@ static void sbp2_set_busy_timeout(struct sbp2_logical_unit *lu)
 	struct fw_transaction t;
 	static u32 busy_timeout;
 
-	/* FIXME: should we try to set cycle_limit and second_limit too? */
-	busy_timeout = cpu_to_be32(SBP2_RETRY_LIMIT);
+	busy_timeout = cpu_to_be32(SBP2_CYCLE_LIMIT | SBP2_RETRY_LIMIT);
 
 	fw_send_request(device->card, &t, TCODE_WRITE_QUADLET_REQUEST,
 			lu->tgt->node_id, lu->generation, device->max_speed,


-- 
Jarod Wilson
jwilson@redhat.com



