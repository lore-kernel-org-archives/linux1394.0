From: Jody McIntyre <linux1394@modernduck.com>
Subject: [PATCH] fix max_partial_datagrams check
Message-ID: <20050111185449.GE17120@conscoop.ottawa.on.ca>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 11 10:55:16 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

Probably depends on the previous patch (2.6.10-bk14 merge) I sent.


Fixed removal of old partial datagrams.  Since max_partial_datagrams can
be changed at runtime, there may be _more_ than max_partial_datagrams
in the list.  Also removed obsolote comment.

Signed-off-by: Jody McIntyre <linux1394@modernduck.com>

Index: linux/drivers/ieee1394/eth1394.c
===================================================================
--- linux.orig/drivers/ieee1394/eth1394.c	2005-01-11 13:33:05.385075120 -0500
+++ linux/drivers/ieee1394/eth1394.c	2005-01-11 13:35:49.465131160 -0500
@@ -165,8 +165,7 @@ MODULE_LICENSE("GPL");
 /* The max_partial_datagrams parameter is the maximum number of fragmented
  * datagrams per node that eth1394 will keep in memory.  Providing an upper
  * bound allows us to limit the amount of memory that partial datagrams
- * consume in the event that some partial datagrams are never completed.  This
- * should probably change to a sysctl item or the like if possible.
+ * consume in the event that some partial datagrams are never completed.
  */
 static int max_partial_datagrams = 25;
 module_param(max_partial_datagrams, int, S_IRUGO | S_IWUSR);
@@ -1188,7 +1187,7 @@ static int ether1394_data_handler(struct
 		lh = find_partial_datagram(pdgl, dgl);
 
 		if (lh == NULL) {
-			if (pdg->sz == max_partial_datagrams) {
+			while (pdg->sz >= max_partial_datagrams) {
 				/* remove the oldest */
 				purge_partial_datagram(pdgl->prev);
 				pdg->sz--;



