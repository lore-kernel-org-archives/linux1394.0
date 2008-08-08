Date: Fri, 8 Aug 2008 14:00:42 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] ieee1394: sbp2: avoid DMA bounce buffers for ORBs
In-Reply-To: <tkrat.4aaf6794a4dd49c1@s5r6.in-berlin.de>
Message-ID: <tkrat.6abbce7c47a1f236@s5r6.in-berlin.de>
References: <tkrat.768de7e4b028b713@s5r6.in-berlin.de>
	<1217877676.3318.32.camel@localhost.localdomain>
	<48975F5F.90906@s5r6.in-berlin.de> <489845FC.4080104@panasas.com>
	<48986B55.80403@s5r6.in-berlin.de> <489871B7.5050904@panasas.com>
	<tkrat.4aaf6794a4dd49c1@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: James Bottomley <James.Bottomley@HansenPartnership.com>, linux-scsi@vger.kernel.org, Boaz Harrosh <bharrosh@panasas.com>

The command ORB pool is used frequently during the whole lifetime of an
SBP-2 logical unit.  It doesn't make sense to let it live outside the
32bit DMA zone.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/ieee1394/sbp2.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

Index: linux-2.6.27-rc2/drivers/ieee1394/sbp2.c
===================================================================
--- linux-2.6.27-rc2.orig/drivers/ieee1394/sbp2.c
+++ linux-2.6.27-rc2/drivers/ieee1394/sbp2.c
@@ -531,7 +531,7 @@ static int sbp2util_create_command_orb_p
 	int i, orbs = sbp2_serialize_io ? 2 : SBP2_MAX_CMDS;
 
 	for (i = 0; i < orbs; i++) {
-		cmd = kzalloc(sizeof(*cmd), GFP_KERNEL);
+		cmd = kzalloc(sizeof(*cmd), GFP_KERNEL | GFP_DMA32);
 		if (!cmd)
 			return -ENOMEM;
 		cmd->command_orb_dma = dma_map_single(hi->host->device.parent,

-- 
Stefan Richter
-=====-==--- =--- -=---
http://arcgraph.de/sr/




