From: "Randy.Dunlap" <rdunlap@xenotime.net>
Subject: [PATCH] eth1394: fix gfp flags type
Message-Id: <20051004200905.610eb0e9.rdunlap@xenotime.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct  4 20:20:28 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: kjo <kernel-janitors@lists.osdl.org>
Cc: alexey <adobriyan@gmail.com>, linux1394-devel@lists.sourceforge.net

From: Randy Dunlap <rdunlap@xenotime.net>

Fix nocast sparse warnings:
drivers/ieee1394/eth1394.c:1651:46: warning: implicit cast to nocast type
drivers/ieee1394/eth1394.c:1667:35: warning: implicit cast to nocast type

Signed-off-by: Randy Dunlap <rdunlap@xenotime.net>
---

 drivers/ieee1394/eth1394.c |    3 ++-
 1 files changed, 2 insertions(+), 1 deletion(-)

diff -Naurp linux-2614-rc2-git6/drivers/ieee1394/eth1394.c~eth1394_gfpmask linux-2614-rc2-git6/drivers/ieee1394/eth1394.c
--- linux-2614-rc2-git6/drivers/ieee1394/eth1394.c~eth1394_gfpmask	2005-08-28 16:41:01.000000000 -0700
+++ linux-2614-rc2-git6/drivers/ieee1394/eth1394.c	2005-10-03 22:35:51.000000000 -0700
@@ -1632,7 +1632,8 @@ static void ether1394_complete_cb(void *
 /* Transmit a packet (called by kernel) */
 static int ether1394_tx (struct sk_buff *skb, struct net_device *dev)
 {
-	int kmflags = in_interrupt() ? GFP_ATOMIC : GFP_KERNEL;
+	unsigned int __nocast kmflags =
+				in_interrupt() ? GFP_ATOMIC : GFP_KERNEL;
 	struct eth1394hdr *eth;
 	struct eth1394_priv *priv = netdev_priv(dev);
 	int proto;


---



