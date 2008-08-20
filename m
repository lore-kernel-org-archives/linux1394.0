Date: Wed, 20 Aug 2008 23:37:51 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [stable patch 1/4] ieee1394: limit early node speed to host interface
	speed
Message-ID: <tkrat.a20f41282e654479@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stable@kernel.org
Cc: linux1394-devel@lists.sourceforge.net

Date: Fri, 11 Apr 2008 16:27:59 +0200
From: Philippe De Muyter <phdm@localhost>
Subject: ieee1394: limit early node speed to host interface speed

[same as commit a6ca4f7081095e3cdeb1a45d66fbe4856eca10d3]

The following patch limits the node speed to the host interface speed,
before using it.

Signed-off-by: Philippe De Muyter <phdm@localhost>

It should actually suffice to do this only for the local node's
speedcap[].  But there is another bug in the speed calculation:
The local node's speed is not correctly propagated to the speeds
which are to be used to access remote nodes.
http://thread.gmane.org/gmane.linux.kernel.firewire.devel/11772/focus=12024

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

This is already in 2.6.26 but not in 2.6.25.  Since 2.6.25.y is
obviously still alive and since I'm about to send three other ieee1394
fixes for consideration for stable, I figured I send this one too.

 drivers/ieee1394/ieee1394_core.c |    2 ++
 1 file changed, 2 insertions(+)

Index: linux-2.6.25.16/drivers/ieee1394/ieee1394_core.c
===================================================================
--- linux-2.6.25.16.orig/drivers/ieee1394/ieee1394_core.c
+++ linux-2.6.25.16/drivers/ieee1394/ieee1394_core.c
@@ -373,6 +373,8 @@ static void build_speed_map(struct hpsb_
 			if (sid->port2 == SELFID_PORT_CHILD) cldcnt[n]++;
 
 			speedcap[n] = sid->speed;
+			if (speedcap[n] > host->csr.lnk_spd)
+				speedcap[n] = host->csr.lnk_spd;
 			n--;
 		}
 	}

-- 
Stefan Richter
-=====-==--- =--- =-=--
http://arcgraph.de/sr/




