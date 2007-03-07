From: =?utf-8?q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>
Subject: [PATCH 5/21] Only use INIT_DELAYED_WORK for first initialization.
Date: Wed,  7 Mar 2007 12:12:40 -0500
Message-Id: <1173287583305-git-send-email-krh@redhat.com>
In-Reply-To: <1173287583255-git-send-email-krh@redhat.com>
References: <11732875761237-git-send-email-krh@redhat.com>
	<1173287581548-git-send-email-krh@redhat.com>
	<117328758213-git-send-email-krh@redhat.com>
	<1173287583255-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Use PREPARE_DELAYED_WORK to just change the function pointer.

Signed-off-by: Kristian HÃ¸gsberg <krh@redhat.com>
---
 drivers/firewire/fw-sbp2.c |    8 ++++----
 1 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/firewire/fw-sbp2.c b/drivers/firewire/fw-sbp2.c
index 2259e22..994914f 100644
--- a/drivers/firewire/fw-sbp2.c
+++ b/drivers/firewire/fw-sbp2.c
@@ -1,5 +1,5 @@
 /*						-*- c-basic-offset: 8 -*-
- * fw-sbp2.c -- SBP2 driver (SCSI over IEEE1394)
+ * fw-spb2.c -- SBP2 driver (SCSI over IEEE1394)
  *
  * Copyright (C) 2005-2007  Kristian Hoegsberg <krh@bitplanet.net>
  *
@@ -577,7 +577,7 @@ static void sbp2_login(struct work_struct *work)
 	sbp2_set_busy_timeout(scsi_id);
 #endif
 
-	INIT_DELAYED_WORK(&sd->work, sbp2_reconnect);
+	PREPARE_DELAYED_WORK(&sd->work, sbp2_reconnect);
 	sbp2_agent_reset(unit);
 
 	retval = add_scsi_devices(unit);
@@ -587,7 +587,7 @@ static void sbp2_login(struct work_struct *work)
 					 NULL);
 		/* Set this back to sbp2_login so we fall back and
 		 * retry login on bus reset. */
-		INIT_DELAYED_WORK(&sd->work, sbp2_login);
+		PREPARE_DELAYED_WORK(&sd->work, sbp2_login);
 	}
 }
 
@@ -714,7 +714,7 @@ static void sbp2_reconnect(struct work_struct *work)
 				 unit->device.bus_id);
 			/* Fall back and try to log in again. */
 			sd->retries = 0;
-			INIT_DELAYED_WORK(&sd->work, sbp2_login);
+			PREPARE_DELAYED_WORK(&sd->work, sbp2_login);
 		}
 		schedule_delayed_work(&sd->work, DIV_ROUND_UP(HZ, 5));
 		return;
-- 
1.4.4.2




