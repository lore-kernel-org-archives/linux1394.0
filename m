Subject: buses without isochronous manager
From: Bernard Leach <leachbj@bouncycastle.org>
Message-Id: <1076098671.2084.5.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb  6 12:34:00 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

I had thought I'd already posted this so sorry if its a dupe.

On buses without an isochronous manager the 2.4.24 the node manager
tries to do a read from the broadcast address.  This small patch stops
that.

cheers,
bern.

--- /usr/src/linux/drivers/ieee1394/nodemgr.c.orig      2004-01-28
22:00:44.000000000 +0100
+++ nodemgr.c   2004-02-06 21:13:40.000000000 +0100
@@ -1261,7 +1261,8 @@
        quadlet_t bc;
        int status;
  
-       if (host->is_irm)
+       /* if irm_id == -1 then there is no IRM on this bus */
+       if (host->is_irm || host->irm_id == (nodeid_t)-1)
                return 1;
  
        status = hpsb_read(host, LOCAL_BUS | (host->irm_id),





