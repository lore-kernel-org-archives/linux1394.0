Message-Id: <20070429154337.581254000@linutronix.de>>
References: <20070429154221.159165000@linutronix.de>>
Date: Sun, 29 Apr 2007 16:10:36 -0000
From: Thomas Gleixner <tglx@linutronix.de>
Subject: [patch 5/9] IEEE1394: Spinlock initializer cleanup
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Content-Disposition: inline; filename=spinlock-cleanup-ieee1394.patch
List-Id: <linux1394-devel.lists.sourceforge.net>
To: LKML <linux-kernel@vger.kernel.org>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Signed-off-by: Thomas Gleixner <tglx@linutronix.de>

---
 drivers/ieee1394/ieee1394_transactions.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

Index: linux-2.6/drivers/ieee1394/ieee1394_transactions.c
===================================================================
--- linux-2.6.orig/drivers/ieee1394/ieee1394_transactions.c
+++ linux-2.6/drivers/ieee1394/ieee1394_transactions.c
@@ -32,7 +32,7 @@
 #ifndef HPSB_DEBUG_TLABELS
 static
 #endif
-spinlock_t hpsb_tlabel_lock = SPIN_LOCK_UNLOCKED;
+DEFINE_SPINLOCK(hpsb_tlabel_lock);
 
 static DECLARE_WAIT_QUEUE_HEAD(tlabel_wq);
 

-- 




