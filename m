From: Adrian Bunk <bunk@fs.tum.de>
Subject: 2.5.73: eth1394.c: ptask might be used uninitialized
Message-ID: <20030624172254.GQ3710@fs.tum.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 24 10:27:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org, linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

In 2.5.73, gcc complains as follows:

<--  snip  -->

...
  CC      drivers/ieee1394/eth1394.o
...
drivers/ieee1394/eth1394.c:1424: warning: `ptask' might be used 
uninitialized in this function
...

<--  snip  -->

It seems something like the patch below might be needed (I didn't check 
for 100% correctness, but it shows what might be needed to fix it).

cu
Adrian

--- linux-2.5.73-not-full/drivers/ieee1394/eth1394.c.old	2003-06-23 23:11:01.000000000 +0200
+++ linux-2.5.73-not-full/drivers/ieee1394/eth1394.c	2003-06-23 23:11:25.000000000 +0200
@@ -1427,7 +1427,7 @@
 	if (skb_is_nonlinear(skb)) {
 		ret = skb_linearize(skb, kmflags);
 		if(ret)
-			goto fail;
+			goto out;
 	}
 
 	ptask = kmem_cache_alloc(packet_task_cache, kmflags);
@@ -1555,6 +1555,7 @@
 		ether1394_free_packet(ptask->packet);
 	if(ptask)
 		kmem_cache_free(packet_task_cache, ptask);
+out:
 	if(skb != NULL) {
 		dev_kfree_skb(skb);
 	}



