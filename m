Message-ID: <3DEE7423.7080901@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Bugfix for raw1394
Content-Type: multipart/mixed;
 boundary="------------090902020505030707020101"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec  4 13:34:02 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------090902020505030707020101
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

I found a bug in raw1394.c. I found some situations, in which the driver 
tried to free tlabels, that were never allocated. The attached patch 
fixes that by assuring, that only in cases, where a tlabel allocation 
happened, they will be freed.

Manfred

--------------090902020505030707020101
Content-Type: text/plain;
 name="ieee1394-svn-694.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="ieee1394-svn-694.diff"

Index: raw1394.c
===================================================================
--- raw1394.c
+++ .svn/tmp/raw1394.c.63132.00001.tmp	Wed Dec  4 22:27:35 2002
@@ -179,7 +179,10 @@
                 req->req.length = 0;
         }
 
-        if (req->req.type != RAW1394_REQ_PHYPACKET)
+        if ((req->req.type == RAW1394_REQ_ASYNC_READ) ||
+	    (req->req.type == RAW1394_REQ_ASYNC_WRITE) ||
+	    (req->req.type == RAW1394_REQ_LOCK) ||
+	    (req->req.type == RAW1394_REQ_LOCK64))
                 hpsb_free_tlabel(packet);
 
         queue_complete_req(req);

--------------090902020505030707020101--




