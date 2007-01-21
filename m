Date: Sun, 21 Jan 2007 20:49:38 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 5/7] firewire: fw-sbp2: remove bogus "emulated" host flag
In-Reply-To: <tkrat.f8892943ba94d712@s5r6.in-berlin.de>
Message-ID: <tkrat.dc493214492a3b1e@s5r6.in-berlin.de>
References: <tkrat.f8892943ba94d712@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

There is no emulation going on here too.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Index: linux/drivers/firewire/fw-sbp2.c
===================================================================
--- linux.orig/drivers/firewire/fw-sbp2.c	2007-01-21 20:08:27.000000000 +0100
+++ linux/drivers/firewire/fw-sbp2.c	2007-01-21 20:11:07.000000000 +0100
@@ -1012,7 +1012,6 @@ static struct scsi_host_template scsi_dr
 	.use_clustering		= ENABLE_CLUSTERING,
 	.cmd_per_lun		= 1,	/* SBP2_MAX_CMDS, */
 	.can_queue		= 1,		/* SBP2_MAX_CMDS, */
-	.emulated		= 1,
 };
 
 static int add_scsi_devices(struct fw_unit *unit)


-- 
Stefan Richter
-=====-=-=== ---= =-=-=
http://arcgraph.de/sr/




