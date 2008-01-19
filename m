Date: Sat, 19 Jan 2008 13:15:05 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] increase login orb reply timeout
In-Reply-To: <47916B89.2060900@redhat.com>
Message-ID: <tkrat.53606c8d2165e248@s5r6.in-berlin.de>
References: <47916B89.2060900@redhat.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

On 18 Jan, Jarod Wilson wrote:
> The old ieee1394 stack had a login orb reply timeout value of 20s. The juju
> firewire stack has a value of 2s for all management orbs. The short timeout
> doesn't leave time for a fair number of devices to reply to login requests,
> particularly when plugged in before they're powered up. Simply increasing the
> login timeout in the juju firewire stack gets a fair number of devices working
> much more reliably.

Jarod, many thanks for finding this.  Curious that nobody noticed this
difference between sbp2 and fw-sbp2 earlier.

But enough with the praise, on to the criticism. :-)

> Note that per the spb2 spec, section 7.4.8, its possible for a device's config
>  rom to specify a timeout value, but upon inspection, most devices don't
> provide one,

*All* my SBP-2 devices provide Unit_Characteristics.

AVLAB 2.5" Drive Kit      (INIC-2430): mgt_ORB_timeout 10, ORB_size 8
IOI FWB-IDE01AB           (INIC-2430): mgt_ORB_timeout 10, ORB_size 8

formac cdrw 16/10/40          (LSI ?): mgt_ORB_timeout 30, ORB_size 8
SmartDisk VST Portable CD-R/W (LSI ?): mgt_ORB_timeout 30, ORB_size 8

Apple Mac mini    (OpenFirmware, x86): mgt_ORB_timeout 30, ORB_size 8

MacPower IceCube            (OXFW911): mgt_ORB_timeout 60, ORB_size 0
MacPower IceCube 800        (OXUF922): mgt_ORB_timeout 60, ORB_size 8
MacPower Igloo              (OXFW912): mgt_ORB_timeout 60, ORB_size 8
Multipower Technology MP382 alias VulcanTech DualDrive 2nd gen
                            (OXFW912): mgt_ORB_timeout 60, ORB_size 8

MacPower Prefect II          (PL3507): mgt_ORB_timeout 64, ORB_size 8

DViCO Momobay CX-1        (TSB42AA9 ): mgt_ORB_timeout 10, ORB_size 8
DViCO Momobay FX-3A       (TSB42AA9A): mgt_ORB_timeout 10, ORB_size 8

Granted, the spec is not 100% clear whether Unit_Characteristics is
mandatory or optional.  But the vast majority of firmware authors
actually decided to stay on the safe side and provide one.

Note though, the firmwares which desire more than 20 seconds (those on
the Oxsemi bridges and the PL3507, with 60*500ms and 64*500ms
respectively) don't actually need that much timeout during login because
their firmwares are clever enough to
  - leave the config ROM blank during power up of the attached IDE
    devices,
  - signal a bus reset when the IDE devices are ready,
  - then deliver login status quickly after the initiator's request.

So, sbp2's 20 seconds timeout is enough for all these devices in
practice.

I logged the Unit_Characteristics this way:

--- linux.orig/drivers/firewire/fw-sbp2.c
+++ linux/drivers/firewire/fw-sbp2.c
@@ -166,6 +166,7 @@ struct sbp2_target {
 
 /* Unit directory keys */
 #define SBP2_CSR_FIRMWARE_REVISION	0x3c
+#define SBP2_CSR_UNIT_CHARACTERISTICS	0x3a
 #define SBP2_CSR_LOGICAL_UNIT_NUMBER	0x14
 #define SBP2_CSR_LOGICAL_UNIT_DIRECTORY	0xd4
 
@@ -804,6 +805,12 @@ static int sbp2_scan_unit_dir(struct sbp
 			*firmware_revision = value;
 			break;
 
+		case SBP2_CSR_UNIT_CHARACTERISTICS:
+			fw_notify("***** %s: mgt_ORB_timeout %d, ORB_size %d\n",
+				  tgt->unit->device.bus_id,
+				  value >> 8 & 0xff, value & 0xff);
+			break;
+
 		case SBP2_CSR_LOGICAL_UNIT_NUMBER:
 			if (sbp2_add_logical_unit(tgt, value) < 0)
 				return -ENOMEM;


> so we won't really buy much by spending the cycles to look for it
> and validate it versus having reasonable timeouts we specify ourselves. If
> anyone comes up with a device that takes longer than 20 seconds for login, and
> it says to expect that in its config rom, we should definitely revisit, but
> until then, probably not worth the effort.

I basically agree to this and to Kristian's respective comment in the
Fedora bugzilla entry.  However, there are more aspects to this.  What
if the firmware really expects the initiator to honor that timeout when
it gets a task management ORB?  We currently don't send those, but we
should keep it in mind if we ever start to use them.  Another example is
"reconnect failed -- try login instead"

Also, we as driver authors prefer that firmware authors honor the spec,
instead of doing what they think is practical or implementing only the
bare minimum which happens to work just so with a certain widely used OS
from the Dark Side.  Vice versa, we as driver authors should also stick
to the spec (as long as actual practice doesn't conflict with the specs)
in order to avoid unexpected breakage.

Anyway, this is all quite theoretical.  Now to your patch submission.

First of all, try to send patches inline.  This allows to easily quote
the patch when replying.  (It also simplifies the import of the patch,
but since we don't have a high frequency of submissions here I don't
really care about that aspect.)
See linux/Documentation/email-clients.txt for how to trick your MUA into
sending the preferred format.

Furthermore, if a patch is known to fix something, it is useful to
describe in the changelog what it fixed.  If applicable, this can be a
bug tracker reference.  Usually I try to characterize a fix already in
the subject line which is the only line to appear in git shortlogs. The
description of the fix may very well be in layman's terms so that
outsiders are ably to judge whether they might benefit from this update.

And finally the obligatory style nitpicking:  There are different
schools regarding

	if {
		expression;
		expression;
	} else
		expression;
vs.		
	if {
		expression;
		expression;
	} else {
		expression;
	}

linux/Documentation/CodingStyle recommends (mandates?) the latter, and
fw-sbp2.c already follows the latter.

So, unless you object, I'm going to submit the patch modified as below.

BTW, I asked myself whether this patch is good to push to Linus before
he releases 2.6.24.  The patch is a noticeable improvement, and I didn't
notice any adverse effect during my few tests today.  However, since the
effects in light of fw-sbp2's current single-threaded workqueue scheme
are probably not fully explored yet, I'm going to send the patch only
after 2.6.24 was released.  It's quite late before the release, and the
patch is not a regression fix, except for those who migrated from sbp2
to fw-sbp2.

Again, thanks a lot for finding this fix.


From: Jarod Wilson <jwilson@redhat.com>
Subject: firewire: fw-sbp2: increase login orb reply timeout, fix "failed to login"

Increase (and rename) the management orb reply timeout value
to 20s to match that of the old firewire stack. 2s simply didn't
give many devices enough time to spin up and reply.

Signed-off-by: Jarod Wilson <jwilson@redhat.com>

Fixes inability to recognize some devices.
Failure mode was "orb reply timed out"/"failed to login".

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de> (style, comments, changelog)
---
 drivers/firewire/fw-sbp2.c |   16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

Index: linux/drivers/firewire/fw-sbp2.c
===================================================================
--- linux.orig/drivers/firewire/fw-sbp2.c
+++ linux/drivers/firewire/fw-sbp2.c
@@ -150,9 +150,16 @@ struct sbp2_target {
 	struct list_head lu_list;
 };
 
-#define SBP2_MAX_SG_ELEMENT_LENGTH	0xf000
+/*
+ * Per section 7.4.8 of the SBP-2 spec, a mgt_ORB_timeout value can be
+ * provided in the config rom.  A high timeout value really only matters
+ * on initial login, where we'll just use 20s rather than hassling with
+ * reading the config rom, since it really wouldn't buy us much.
+ */
+#define SBP2_LOGIN_ORB_TIMEOUT		20000	/* Timeout in ms */
 #define SBP2_ORB_TIMEOUT		2000	/* Timeout in ms */
 #define SBP2_ORB_NULL			0x80000000
+#define SBP2_MAX_SG_ELEMENT_LENGTH	0xf000
 
 #define SBP2_DIRECTION_TO_MEDIA		0x0
 #define SBP2_DIRECTION_FROM_MEDIA	0x1
@@ -487,6 +494,7 @@ sbp2_send_management_orb(struct sbp2_log
 {
 	struct fw_device *device = fw_device(lu->tgt->unit->device.parent);
 	struct sbp2_management_orb *orb;
+	unsigned int timeout;
 	int retval = -ENOMEM;
 
 	orb = kzalloc(sizeof(*orb), GFP_ATOMIC);
@@ -517,6 +525,9 @@ sbp2_send_management_orb(struct sbp2_log
 		orb->request.misc |=
 			MANAGEMENT_ORB_EXCLUSIVE(sbp2_param_exclusive_login) |
 			MANAGEMENT_ORB_RECONNECT(0);
+		timeout = SBP2_LOGIN_ORB_TIMEOUT;
+	} else {
+		timeout = SBP2_ORB_TIMEOUT;
 	}
 
 	fw_memcpy_to_be32(&orb->request, &orb->request, sizeof(orb->request));
@@ -533,8 +544,7 @@ sbp2_send_management_orb(struct sbp2_log
 	sbp2_send_orb(&orb->base, lu, node_id, generation,
 		      lu->tgt->management_agent_address);
 
-	wait_for_completion_timeout(&orb->done,
-				    msecs_to_jiffies(SBP2_ORB_TIMEOUT));
+	wait_for_completion_timeout(&orb->done, msecs_to_jiffies(timeout));
 
 	retval = -EIO;
 	if (sbp2_cancel_orbs(lu) == 0) {

-- 
Stefan Richter
-=====-==--- ---= =--==
http://arcgraph.de/sr/




