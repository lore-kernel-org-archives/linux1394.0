From: Erik Andersen <andersen@codepoet.org>
Subject: cold plugged drives and sbp2 login timeouts
Message-ID: <20031023195405.GA7925@codepoet.org>
Reply-To: andersen@codepoet.org
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 23 13:00:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

After running a number of tests, I found that this change to
nodemgr.c is responsible for the problems I have been seeing.

    http://www.linux1394.org/viewcvs/ieee1394/trunk/nodemgr.c?r1=953&r2=967
    "Fix sending of PHY config packet so that a proper root node gets selected."

Applying this patch, which merely reverts a line from the above
linked change, makes everything work perfectly for me once again.

--- ieee1394/nodemgr.c~	2003-10-23 03:57:22.000000000 -0600
+++ ieee1394/nodemgr.c	2003-10-23 04:57:40.000000000 -0600
@@ -1237,7 +1237,7 @@
 	/* If there is no bus manager then we should set the root node's
 	 * force_root bit to promote bus stability per the 1394
 	 * spec. (8.4.2.6) */
-	if (host->busmgr_id == 0xffff && host->node_count > 1)
+	if (host->busmgr_id == 0x3f && host->node_count > 1)
 	{
 		u16 root_node = host->node_count - 1;
 		struct node_entry *ne = find_entry_by_nodeid(host, root_node | LOCAL_BUS);

 -Erik

--
Erik B. Andersen             http://codepoet-consulting.com/
--This message was written using 73% post-consumer electrons--



