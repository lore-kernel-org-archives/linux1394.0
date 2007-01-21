Date: Sun, 21 Jan 2007 20:50:11 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 6/7] firewire: fw-sbp2: remove unused macro
In-Reply-To: <tkrat.f8892943ba94d712@s5r6.in-berlin.de>
Message-ID: <tkrat.67c5fdea25fe85ac@s5r6.in-berlin.de>
References: <tkrat.f8892943ba94d712@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Index: linux/drivers/firewire/fw-sbp2.c
===================================================================
--- linux.orig/drivers/firewire/fw-sbp2.c	2007-01-21 20:11:07.000000000 +0100
+++ linux/drivers/firewire/fw-sbp2.c	2007-01-21 20:13:18.000000000 +0100
@@ -64,7 +64,6 @@ struct sbp2_device {
 
 #define SBP2_MAX_SG_ELEMENT_LENGTH	0xf000
 #define SBP2_MAX_SECTORS		255	/* Max sectors supported */
-#define SBP2_MAX_CMDS			8	/* This should be safe */
 
 #define SBP2_ORB_NULL			0x80000000
 
@@ -1010,8 +1009,8 @@ static struct scsi_host_template scsi_dr
 	.this_id		= -1,
 	.sg_tablesize		= SG_ALL,
 	.use_clustering		= ENABLE_CLUSTERING,
-	.cmd_per_lun		= 1,	/* SBP2_MAX_CMDS, */
-	.can_queue		= 1,		/* SBP2_MAX_CMDS, */
+	.cmd_per_lun		= 1,
+	.can_queue		= 1,
 };
 
 static int add_scsi_devices(struct fw_unit *unit)


-- 
Stefan Richter
-=====-=-=== ---= =-=-=
http://arcgraph.de/sr/




