From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [RFC PATCH] Use device-provided orb timeout for login attempts
Date: Fri, 25 Jan 2008 13:40:29 -0500
References: <200801251319.50596.jwilson@redhat.com>
In-Reply-To: <200801251319.50596.jwilson@redhat.com>
MIME-Version: 1.0
Message-Id: <200801251340.29581.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Friday 25 January 2008 01:19:50 pm Jarod Wilson wrote:
> Here's a first cut at using the management orb timeout value provided by a
> given device's config rom, imposing upper and lower bounds checks as
> previously discussed. A few things for further discussion:
>
> - What are sane upper and lower bounds for the login timeout, so that
>   we can handle broken or insane rom values. I've used 40s and 5s for
>   upper and lower bounds initially.
>
> - Is there a header file somewhere I'm not seeing that provides MIN()
>   and MAX() that we should be including, rather defining macros
>   in fw-sbp2.c?


Kristian says there *is* a typesafe min()/max() macro pair. I'll figure out
how to get those wired up soonish...

> - Should we bother with the notification if we override the timeout
>   value provided by the device config rom?


Gah. As Kristian also pointed out, I left out a chunk of the patch... This
version should work a bit better...

---

diff --git a/drivers/firewire/fw-sbp2.c b/drivers/firewire/fw-sbp2.c
index 4c2485c..ac6b219 100644
--- a/drivers/firewire/fw-sbp2.c
+++ b/drivers/firewire/fw-sbp2.c
@@ -148,15 +148,20 @@ struct sbp2_target {
 
 	unsigned workarounds;
 	struct list_head lu_list;
+
+	unsigned int mgt_orb_timeout;
+	unsigned int orb_size;
 };
 
 /*
  * Per section 7.4.8 of the SBP-2 spec, a mgt_ORB_timeout value can be
- * provided in the config rom.  A high timeout value really only matters
- * on initial login, where we'll just use 20s rather than hassling with
- * reading the config rom, since it really wouldn't buy us much.
+ * provided in the config rom. Most devices do provide a value, which
+ * we'll use for login management orbs, but with some sane limits.
  */
-#define SBP2_LOGIN_ORB_TIMEOUT		20000	/* Timeout in ms */
+#define SBP2_MIN_LOGIN_ORB_TIMEOUT	5000	/* Timeout in ms */
+#define SBP2_MAX_LOGIN_ORB_TIMEOUT	40000	/* Timeout in ms */
+#define MIN(x, y)			((x) < (y) ? (x) : (y))
+#define MAX(x, y)			((x) > (y) ? (x) : (y))
 #define SBP2_ORB_TIMEOUT		2000	/* Timeout in ms */
 #define SBP2_ORB_NULL			0x80000000
 #define SBP2_MAX_SG_ELEMENT_LENGTH	0xf000
@@ -165,6 +170,7 @@ struct sbp2_target {
 #define SBP2_DIRECTION_FROM_MEDIA	0x1
 
 /* Unit directory keys */
+#define SBP2_CSR_UNIT_CHARACTERISTICS	0x3a
 #define SBP2_CSR_FIRMWARE_REVISION	0x3c
 #define SBP2_CSR_LOGICAL_UNIT_NUMBER	0x14
 #define SBP2_CSR_LOGICAL_UNIT_DIRECTORY	0xd4
@@ -494,7 +500,7 @@ sbp2_send_management_orb(struct sbp2_logical_unit *lu, int node_id,
 {
 	struct fw_device *device = fw_device(lu->tgt->unit->device.parent);
 	struct sbp2_management_orb *orb;
-	unsigned int timeout;
+	unsigned int rom_timeout, timeout;
 	int retval = -ENOMEM;
 
 	orb = kzalloc(sizeof(*orb), GFP_ATOMIC);
@@ -526,7 +532,13 @@ sbp2_send_management_orb(struct sbp2_logical_unit *lu, int node_id,
 		orb->request.misc |=
 			MANAGEMENT_ORB_RECONNECT(2) |
 			MANAGEMENT_ORB_EXCLUSIVE(sbp2_param_exclusive_login);
-		timeout = SBP2_LOGIN_ORB_TIMEOUT;
+		rom_timeout = lu->tgt->mgt_orb_timeout * 500; /* in ms */
+		timeout = MIN(SBP2_MAX_LOGIN_ORB_TIMEOUT,
+			      MAX(rom_timeout, SBP2_MIN_LOGIN_ORB_TIMEOUT));
+		if (rom_timeout != timeout)
+			fw_notify("Device config rom gave us a %ds management "
+				  "ORB timeout, overriding to %ds\n",
+				  rom_timeout / 1000, timeout / 1000);
 	} else {
 		timeout = SBP2_ORB_TIMEOUT;
 	}
@@ -798,6 +810,11 @@ static int sbp2_scan_unit_dir(struct sbp2_target *tgt, u32 *directory,
 			*firmware_revision = value;
 			break;
 
+		case SBP2_CSR_UNIT_CHARACTERISTICS:
+			tgt->mgt_orb_timeout = value >> 8 & 0xff;
+			tgt->orb_size = value & 0xff;
+			break;
+
 		case SBP2_CSR_LOGICAL_UNIT_NUMBER:
 			if (sbp2_add_logical_unit(tgt, value) < 0)
 				return -ENOMEM;


-- 
Jarod Wilson
jwilson@redhat.com



