From: Ben Collins <bcollins@debian.org>
Subject: RFC: raw1394 change
Message-ID: <20021013154126.GD567@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 13 08:42:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: aeb@linux1394.org
Cc: linux1394-devel@lists.sourceforge.net

Andreas, can you make sure that this patch is not insane or that I am
missing something obvious?

queue_complete_cb() always takes the request as it's argument, so it
seems only safe to initialize the tq using that, rather than delay it.

I'm getting ready to replace the use of tqueue/workqueue for our package
complete queue (because I currently have it broken, I'll explain that
later), and this change will make it a bit easier to do cleanly.

Index: raw1394.c
===================================================================
--- raw1394.c
+++ .svn/tmp/raw1394.c.62500.00001.tmp	2002-10-13 11:33:41.000000000 -0400
@@ -107,7 +107,7 @@
         if (req != NULL) {
                 memset(req, 0, sizeof(struct pending_request));
                 INIT_LIST_HEAD(&req->list);
-                HPSB_INIT_WORK(&req->tq, (void(*)(void*))queue_complete_cb, NULL);
+                HPSB_INIT_WORK(&req->tq, (void(*)(void*))queue_complete_cb, req);
         }
 
         return req;
@@ -753,7 +753,6 @@
                 return sizeof(struct raw1394_request);
         }
 
-        req->tq.data = req;
         hpsb_add_packet_complete_task(packet, &req->tq);
 
         spin_lock_irq(&fi->reqlists_lock);

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



