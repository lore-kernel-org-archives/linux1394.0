From: Olaf Hering <olh@suse.de>
Subject: typo in branches/linux-2.4/nodemgr.c
Message-ID: <20030315091449.GA25025@suse.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar 15 01:16:15 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

hi is not declared in nodemgr_node_probe().

Index: nodemgr.c
===================================================================
--- nodemgr.c   (revision 844)
+++ nodemgr.c   (working copy)
@@ -1149,8 +1149,8 @@ static void nodemgr_node_probe(struct hp
         * were still on the bus.  The bus reset increased
         * hi->reset_sem,
         * so there's a bus scan pending which will do the clean up
         * eventually. */
-       if (generation == get_hpsb_generation(hi->host))
-               nodemgr_node_probe_cleanup(hi->host, generation);
+       if (generation == get_hpsb_generation(host))
+               nodemgr_node_probe_cleanup(host, generation);

        return;
 }


-- 
A: No.
Q: Should I include quotations after my reply?



