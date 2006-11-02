Date: Thu, 2 Nov 2006 21:19:44 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 03/15] ieee1394: sbp2: remove dead code
In-Reply-To: <tkrat.9c1e9f9fae4354ff@s5r6.in-berlin.de>
Message-ID: <tkrat.e0de00a2be79410c@s5r6.in-berlin.de>
References: <tkrat.9c1e9f9fae4354ff@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This has been within #if 0 for a long time and is wrong anyway.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/ieee1394/sbp2.c |   15 ---------------
 1 files changed, 15 deletions(-)

Index: linux/drivers/ieee1394/sbp2.c
===================================================================
--- linux.orig/drivers/ieee1394/sbp2.c	2006-10-31 12:53:39.000000000 +0100
+++ linux/drivers/ieee1394/sbp2.c	2006-10-31 13:01:35.000000000 +0100
@@ -2542,21 +2542,6 @@ static void sbp2scsi_complete_command(st
 	}
 
 	/*
-	 * If a unit attention occurs, return busy status so it gets
-	 * retried... it could have happened because of a 1394 bus reset
-	 * or hot-plug...
-	 * XXX  DID_BUS_BUSY is actually a bad idea because it will defy
-	 * the scsi layer's retry logic.
-	 */
-#if 0
-	if ((scsi_status == SBP2_SCSI_STATUS_CHECK_CONDITION) &&
-	    (SCpnt->sense_buffer[2] == UNIT_ATTENTION)) {
-		SBP2_DEBUG("UNIT ATTENTION - return busy");
-		SCpnt->result = DID_BUS_BUSY << 16;
-	}
-#endif
-
-	/*
 	 * Tell scsi stack that we're done with this command
 	 */
 	done(SCpnt);





