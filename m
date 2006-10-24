Date: Mon, 23 Oct 2006 21:44:36 -0700
From: Randy Dunlap <randy.dunlap@oracle.com>
Subject: [PATCH] ieee1394: fix printk format warning
Message-Id: <20061023214436.880d382e.randy.dunlap@oracle.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: akpm <akpm@osdl.org>, stefanr@s5r6.in-berlin.de

From: Randy Dunlap <randy.dunlap@oracle.com>

Fix printk format warning:
drivers/ieee1394/nodemgr.c:364: warning: long long unsigned int format, u64 arg (arg 3)

Signed-off-by: Randy Dunlap <randy.dunlap@oracle.com>
---

 drivers/ieee1394/nodemgr.c |    2 +-
 1 files changed, 1 insertion(+), 1 deletion(-)

--- linux-2619-rc3-pv.orig/drivers/ieee1394/nodemgr.c
+++ linux-2619-rc3-pv/drivers/ieee1394/nodemgr.c
@@ -361,7 +361,7 @@ static ssize_t fw_show_ne_tlabels_mask(s
 #endif
 	spin_unlock_irqrestore(&hpsb_tlabel_lock, flags);
 
-	return sprintf(buf, "0x%016llx\n", tm);
+	return sprintf(buf, "0x%016llx\n", (unsigned long long)tm);
 }
 static DEVICE_ATTR(tlabels_mask, S_IRUGO, fw_show_ne_tlabels_mask, NULL);
 #endif /* HPSB_DEBUG_TLABELS */


---



