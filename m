Date: Thu, 26 Jul 2007 01:43:40 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [RFC PATCH 6/6] firewire: fw-sbp2: remove some log messages
In-Reply-To: <tkrat.da1ec43685b0b9af@s5r6.in-berlin.de>
Message-ID: <tkrat.93f3f70fb4b05c2e@s5r6.in-berlin.de>
References: <tkrat.5b5d4afd766f775e@s5r6.in-berlin.de>
	<tkrat.794e8bbb5708ce25@s5r6.in-berlin.de>
	<tkrat.e500fa98795b04c4@s5r6.in-berlin.de>
	<tkrat.82323335e79ef020@s5r6.in-berlin.de>
	<tkrat.4a384a827862d721@s5r6.in-berlin.de>
	<tkrat.da1ec43685b0b9af@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

This could be merged one release after the multi LU patch was merged.

 drivers/firewire/fw-sbp2.c |    6 ------
 1 file changed, 6 deletions(-)

Index: linux/drivers/firewire/fw-sbp2.c
===================================================================
--- linux.orig/drivers/firewire/fw-sbp2.c
+++ linux/drivers/firewire/fw-sbp2.c
@@ -607,12 +607,6 @@ static void sbp2_login(struct work_struc
 
 	fw_notify("logged in to sbp2 unit %s LUN %04x (%d retries)\n",
 		  unit->device.bus_id, lu->lun, lu->retries);
-	fw_notify(" - management_agent_address:    0x%012llx\n",
-		  (unsigned long long) lu->tgt->management_agent_address);
-	fw_notify(" - command_block_agent_address: 0x%012llx\n",
-		  (unsigned long long) lu->command_block_agent_address);
-	fw_notify(" - status write address:        0x%012llx\n",
-		  (unsigned long long) lu->address_handler.offset);
 
 #if 0
 	/* FIXME: The linux1394 sbp2 does this last step. */

-- 
Stefan Richter
-=====-=-=== -=== ==-=-
http://arcgraph.de/sr/




