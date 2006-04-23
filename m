From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 4/7 take_2] sbp2: sbp2 remove ohci1394 specific constant
In-Reply-To: <tkrat.2aeb5521500e946a@s5r6.in-berlin.de>
Message-ID: <tkrat.356fa0c3b60700b2@s5r6.in-berlin.de>
References: <tkrat.2c541162432ec304@s5r6.in-berlin.de>
 <tkrat.d2b95bbf82be6a24@s5r6.in-berlin.de>
 <tkrat.ef33717d71fc154f@s5r6.in-berlin.de>
 <tkrat.5d1131fcb6dea1ed@s5r6.in-berlin.de>
 <tkrat.2aeb5521500e946a@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 23 05:39:02 2006
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>

sbp2: sbp2 remove ohci1394 specific constant

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
update:  Replaces patch 4/7 ''sbp2: re-enable posted writes for status
fifo'' of first take.  Rediff to let it apply after patch ''ohci1394,
sbp2: fix "scsi_add_device failed" with PL-3507 based devices''.

Index: linux/drivers/ieee1394/sbp2.c
===================================================================
--- linux.orig/drivers/ieee1394/sbp2.c	2006-04-22 18:06:43.000000000 +0200
+++ linux/drivers/ieee1394/sbp2.c	2006-04-22 18:07:21.000000000 +0200
@@ -847,7 +847,7 @@ static struct scsi_id_instance_data *sbp
 	scsi_id->status_fifo_addr = hpsb_allocate_and_register_addrspace(
 			&sbp2_highlevel, ud->ne->host, &sbp2_ops,
 			sizeof(struct sbp2_status_block), sizeof(quadlet_t),
-			0x010000000000ULL, CSR1212_ALL_SPACE_END);
+			ud->ne->host->low_addr_space, CSR1212_ALL_SPACE_END);
 	if (!scsi_id->status_fifo_addr) {
 		SBP2_ERR("failed to allocate status FIFO address range");
 		goto failed_alloc;





