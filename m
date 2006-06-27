Date: Tue, 27 Jun 2006 22:54:12 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [RFT PATCH] ieee1394: sbp2: enable auto spin-up for Maxtor disks
Message-ID: <tkrat.4b47e93f15c0a533@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux1394-user@lists.sourceforge.net, linux-scsi@vger.kernel.org

At least Maxtor OneTouch III require a "start stop unit" command after
auto spin-down before the next access can proceed.  This patch activates
the responsible code in scsi_mod for all Maxtor SBP-2 disks.
https://bugzilla.novell.com/show_bug.cgi?id=183011

Maybe that should be done for all SBP-2 disks, but better be cautious.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Applicable to Linux 2.6.17 and 2.6.17-mm2,  can be easily adapted to
older kernels.  Sorry for the cross-post but I need testers.  I don't
have Maxtor enclosures (affected or unaffected) and none of my
FireWire disks needs this patch.

Index: linux/drivers/ieee1394/sbp2.c
===================================================================
--- linux.orig/drivers/ieee1394/sbp2.c	2006-06-27 22:13:23.000000000 +0200
+++ linux/drivers/ieee1394/sbp2.c	2006-06-27 22:20:48.000000000 +0200
@@ -2516,6 +2516,9 @@ static int sbp2scsi_slave_configure(stru
 		sdev->skip_ms_page_8 = 1;
 	if (scsi_id->workarounds & SBP2_WORKAROUND_FIX_CAPACITY)
 		sdev->fix_capacity = 1;
+	if (scsi_id->ne->guid_vendor_id == 0x0010b9 && /* Maxtor's OUI */
+	    (sdev->type == TYPE_DISK || sdev->type == TYPE_RBC))
+		sdev->allow_restart = 1;
 	return 0;
 }
 





