From: Jody McIntyre <scjody@modernduck.com>
Subject: [PATCH] raw1394: Eliminate incorrect down_interruptible()
Message-ID: <20060213041331.GG3072@conscoop.ottawa.on.ca>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 12 20:14:10 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

down_interruptible() should not be used without checking its return status.
In this case, down() is the correct thing to do.

Signed-off-by: Jody McIntyre <scjody@modernduck.com>

Index: linux/drivers/ieee1394/raw1394.c
===================================================================
--- linux.orig/drivers/ieee1394/raw1394.c
+++ linux/drivers/ieee1394/raw1394.c
@@ -2800,7 +2800,7 @@ static int raw1394_release(struct inode 
 		spin_unlock_irqrestore(&fi->reqlists_lock, flags);
 
 		if (!done)
-			down_interruptible(&fi->complete_sem);
+			down(&fi->complete_sem);
 	}
 
 	/* Remove any sub-trees left by user space programs */



