Message-ID: <417D84E7.40603@osdl.org>
From: "Randy.Dunlap" <rddunlap@osdl.org>
MIME-Version: 1.0
Subject: [PATCH] eth1394: use module_param
Content-Type: multipart/mixed;
 boundary="------------020403050507090401090001"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 25 16:08:01 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: akpm <akpm@osdl.org>, rusty@rustcorp.com.au, bcollins@debian.org, linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------020403050507090401090001
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit


Rusty, what drivers or arches have you already done?
or where should I work on these?

-- 
~Randy

--------------020403050507090401090001
Content-Type: text/x-patch;
 name="eth1394_modparam.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="eth1394_modparam.patch"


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

--------------020403050507090401090001--



