Subject: svn trunk and 2.5 bk
From: "James H. Cloos Jr." <cloos@jhcloos.com>
Message-ID: <m3vg22cc6a.fsf@lugabout.jhcloos.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec 10 04:05:09 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I've been trying for a few days to get a working 2.5 bk current
compile w/ working sbp2.  I'm still not there, but found that to get
the svn trunk tree to compile in 2.5 I needed the following patch.

The additional #include fixed an implicitly defined error, and the
sbp2_handle_physdma_{read,write} changes make sbp2.c match sbp2.h.

Also, a recent change in linus' tree removed a doubled #include of
<linux/blk.h> in sbp2.c.

With these changes, it does compile, and no oopsen occur as they do
with the ohci code in linus' tree, but I cannot get sbp2 to add the
disk to the scsi sub-system.  This is probably do to the recent
changes in the scsi layer and how hotplugging is now supposed to be
done by the scsi users.  I'll probably try to figure out what has to
be changed later today, but cannot presume success....


-JimC


diff -Nru a/drivers/ieee1394/sbp2.c b/drivers/ieee1394/sbp2.c
--- a/drivers/ieee1394/sbp2.c	Fri Dec  6 13:18:03 2002
+++ b/drivers/ieee1394/sbp2.c	Fri Dec  6 21:28:55 2002
@@ -308,6 +308,7 @@
 #include <linux/list.h>
 #include <linux/string.h>
 #include <linux/slab.h>
+#include <linux/interrupt.h>
 #include <linux/fs.h>
 #include <linux/poll.h>
 #include <linux/module.h>
@@ -1321,7 +1322,7 @@
  * physical dma in hardware). Mostly just here for debugging...
  */
 static int sbp2_handle_physdma_write(struct hpsb_host *host, int nodeid, int destid, quadlet_t *data,
-                                     u64 addr, unsigned int length)
+                                     u64 addr, unsigned int length, u16 flags)
 {
 
         /*
@@ -1337,7 +1338,7 @@
  * physical dma in hardware). Mostly just here for debugging...
  */
 static int sbp2_handle_physdma_read(struct hpsb_host *host, int nodeid, quadlet_t *data,
-                                    u64 addr, unsigned int length)
+                                    u64 addr, unsigned int length, u16 flags)
 {
 
         /*




