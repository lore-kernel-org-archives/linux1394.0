Message-Id: <200403251950.i2PJo8in013234@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: best snv stack version for a 2.4.25 kernel?
In-Reply-To: <20040324220906.GA16519@codepoet.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 25 11:51:07 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: andersen@codepoet.org
Cc: linux1394-devel@lists.sourceforge.net

On 24 Mar, Erik Andersen wrote:
> This next patch is technically wrong, but without it coldplug
> does not work properly for me with some 1394 cards:
> http://www.codepoet.org/kernel/008-ieee1394-fix.bz2

Which changes this in nodemgr.c:
@@ -1236,7 +1236,7 @@
        /* If there is no bus manager then we should set the root node's
         * force_root bit to promote bus stability per the 1394
         * spec. (8.4.2.6) */
-       if (host->busmgr_id == 0xffff && host->node_count > 1)
+       if (host->busmgr_id == 0x3f && host->node_count > 1)
        {
                u16 root_node = host->node_count - 1;
                struct node_entry *ne = find_entry_by_nodeid(host, root_node | LOCAL_BUS);

What about this variant?
	if (NODEID_TO_NODE(host->busmgr_id) == 63 && host->node_count > 1)

-- 
Stefan Richter
-=====-=-=-- --== ==--=
http://arcgraph.de/sr/




