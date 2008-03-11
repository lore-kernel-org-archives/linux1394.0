Date: Tue, 11 Mar 2008 22:10:16 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] firewire: fw-sbp2: endianess annotation
In-Reply-To: <47D1B761.4070207@s5r6.in-berlin.de>
Message-ID: <tkrat.34e005b4d5bfe63b@s5r6.in-berlin.de>
References: <200803060015.40357.jwilson@redhat.com>
	<200803060030.22754.jwilson@redhat.com>
	<200803070136.28170.jwilson@redhat.com>
	<200803070143.31896.jwilson@redhat.com>
	<47D1B761.4070207@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Should be folded into "firewire: fw-sbp2: set single-phase retry_limit"
before commit to for-linus.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

diff --git a/drivers/firewire/fw-sbp2.c b/drivers/firewire/fw-sbp2.c
index 366981b..fa3be7f 100644
--- a/drivers/firewire/fw-sbp2.c
+++ b/drivers/firewire/fw-sbp2.c
@@ -831,7 +831,7 @@ static void sbp2_set_busy_timeout(struct sbp2_logical_unit *lu)
 	struct fw_device *device = fw_device(lu->tgt->unit->device.parent);
 	DECLARE_COMPLETION_ONSTACK(done);
 	struct fw_transaction t;
-	static u32 busy_timeout;
+	static __be32 busy_timeout;
 
 	busy_timeout = cpu_to_be32(SBP2_CYCLE_LIMIT | SBP2_RETRY_LIMIT);
 

-- 
Stefan Richter
-=====-==--- --== -=-==
http://arcgraph.de/sr/




