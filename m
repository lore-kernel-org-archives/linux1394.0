From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] sbp2: update comment in sbp2_broken_inquiry_list
Message-ID: <tkrat.c8b4bc29bf6990c8@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 19 03:44:01 2006
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

sbp2: update comment in sbp2_broken_inquiry_list

Document fix for another SBP-2 bridge.  Follow-up to patch "sbp2: update
36byte inquiry workaround (fix compatibility regression)"

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Index: linux-2.6.16-rc3/drivers/ieee1394/sbp2.c
===================================================================
--- linux-2.6.16-rc3.orig/drivers/ieee1394/sbp2.c	2006-02-15 17:01:40.000000000 +0100
+++ linux-2.6.16-rc3/drivers/ieee1394/sbp2.c	2006-02-19 12:28:43.000000000 +0100
@@ -270,10 +270,11 @@ static struct hpsb_protocol_driver sbp2_
  * Yields a few false positives but did not break other devices so far.
  */
 static u32 sbp2_broken_inquiry_list[] = {
-	0x00002800,	/* Stefan Richter <stefanr@s5r6.in-berlin.de> */
-			/* DViCO Momobay CX-1 */
-	0x00000200	/* Andreas Plesch <plesch@fas.harvard.edu> */
-			/* QPS Fire DVDBurner */
+	/* DViCO Momobay CX-1; Stefan Richter <stefanr@s5r6.in-berlin.de> */
+	0x00002800,
+	/* QPS Fire DVDBurner; Andreas Plesch <plesch@fas.harvard.edu>,
+	 * AVLAB 1394b-to-IDE 2.5" Drive Kit; <stefanr@s5r6.in-berlin.de> */
+	0x00000200
 };
 
 /**************************************





