From: "Randy.Dunlap" <rddunlap@osdl.org>
Subject: [PATCH] eth1394: convert to module_param()
Message-Id: <20041130170011.03870c0d.rddunlap@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 30 17:24:02 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bcollins@debian.org, akpm <akpm@osdl.org>

(resend)

Convert eth1394 to use module_param().

Signed-off-by: Randy Dunlap <rddunlap@osdl.org>

diffstat:=
 drivers/ieee1394/eth1394.c |    4 ++--
 1 files changed, 2 insertions(+), 2 deletions(-)

diff -Naurp ./drivers/ieee1394/eth1394.c~eth1394_modparam ./drivers/ieee1394/eth1394.c
--- ./drivers/ieee1394/eth1394.c~eth1394_modparam	2004-10-25 14:18:44.584464688 -0700
+++ ./drivers/ieee1394/eth1394.c	2004-10-25 15:52:55.621268184 -0700
@@ -168,11 +168,11 @@ MODULE_LICENSE("GPL");
  * consume in the event that some partial datagrams are never completed.  This
  * should probably change to a sysctl item or the like if possible.
  */
-MODULE_PARM(max_partial_datagrams, "i");
+static int max_partial_datagrams = 25;
+module_param(max_partial_datagrams, int, 0);
 MODULE_PARM_DESC(max_partial_datagrams,
 		 "Maximum number of partially received fragmented datagrams "
 		 "(default = 25).");
-static int max_partial_datagrams = 25;
 
 
 static int ether1394_header(struct sk_buff *skb, struct net_device *dev,


---



