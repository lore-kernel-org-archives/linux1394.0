Message-ID: <3F844A74.7090601@exavio.com.cn>
From: Peter Yao <peter@exavio.com.cn>
MIME-Version: 1.0
Subject: [patch]Error cleanup code in sbp2_remove_device
Content-Type: multipart/mixed;
 boundary="------------010906010001070501090909"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct  8 02:36:03 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------010906010001070501090909
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit


--------------010906010001070501090909
Content-Type: text/plain;
 name="sbp2.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="sbp2.patch"

--- sbp2.c.orig	Wed Oct  8 17:22:38 2003
+++ sbp2.c	Wed Oct  8 17:31:10 2003
@@ -946,6 +946,7 @@
 	/*
 	 * Find an empty spot to stick our scsi id instance data. 
 	 */
+	scsi_id->id = -1;
 	for (i = 0; i < hi->scsi_host->max_id; i++) {
 		if (!hi->scsi_id[i]) {
 			hi->scsi_id[i] = scsi_id;
@@ -1030,7 +1031,7 @@
 	/* Clean up any other structures */
 	sbp2util_remove_command_orb_pool(scsi_id);
 
-	hi->scsi_id[scsi_id->id] = NULL;
+	if (scsi_id->id > -1) hi->scsi_id[scsi_id->id] = NULL;
 
 	if (scsi_id->login_response) {
 		pci_free_consistent(hi->host->pdev,

--------------010906010001070501090909--




