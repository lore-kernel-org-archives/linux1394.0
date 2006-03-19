From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 3/3] sbp2: make TSB42AA9 workaround specific to Momobay CX-1
In-Reply-To: <tkrat.6ede61622c4a1c6b@s5r6.in-berlin.de>
Message-ID: <tkrat.ea98e6d219ffa18c@s5r6.in-berlin.de>
References: <tkrat.3875542d0b42efd5@s5r6.in-berlin.de>
 <tkrat.f5646fc94d2b5fc1@s5r6.in-berlin.de>
 <tkrat.6ede61622c4a1c6b@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 19 05:29:01 2006
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>, Mathieu Chouquet-Stringer <ml2news@free.fr>

sbp2: make TSB42AA9 workaround specific to Momobay CX-1

The workarounds are not required for DViCO Momobay FX-3A and AFAIR not
for Momobay CX-2. These contain an TSB42AA9A but feature the same
firmware_revision value as the older DViCO Momobay CX-1.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

depends on patch "sbp2: add read_capacity workaround for iPod"

Index: linux-2.6.16-rc6/drivers/ieee1394/sbp2.c
===================================================================
--- linux-2.6.16-rc6.orig/drivers/ieee1394/sbp2.c	2006-03-19 13:29:32.000000000 +0100
+++ linux-2.6.16-rc6/drivers/ieee1394/sbp2.c	2006-03-19 13:30:33.000000000 +0100
@@ -299,8 +299,9 @@ static const struct {
 	u32 model_id;
 	unsigned workarounds;
 } sbp2_workarounds_table[] = {
-	/* TSB42AA9 */ {
+	/* DViCO Momobay CX-1 with TSB42AA9 bridge */ {
 		.firmware_revision	= 0x002800,
+		.model_id		= 0x001010,
 		.workarounds		= SBP2_WORKAROUND_INQUIRY_36 |
 					  SBP2_WORKAROUND_MODE_SENSE_8,
 	},





