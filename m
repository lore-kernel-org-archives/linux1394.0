From: Olaf Hering <olh@suse.de>
Subject: wrong prototype in branches/linux-2.4/sbp2.h
Message-ID: <20030729183839.GA27565@suse.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 29 11:41:08 2003
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I think this one is required for rev 1018.


diff -u linux-2.4.21/drivers/ieee1394/sbp2.h linux-2.4.21.x86_64/drivers/ieee1394/sbp2.h
--- linux-2.4.21/drivers/ieee1394/sbp2.h        2003-07-29 17:29:31.000000000 +0200
+++ linux-2.4.21.x86_64/drivers/ieee1394/sbp2.h 2003-07-29 17:42:03.000000000 +0200
@@ -482,9 +482,9 @@

 #ifdef CONFIG_IEEE1394_SBP2_PHYS_DMA
 static int sbp2_handle_physdma_write(struct hpsb_host *host, int nodeid, int destid, quadlet_t *data,
-                                     u64 addr, unsigned int length, u16 flags);
+                                     u64 addr, size_t length, u16 flags);
 static int sbp2_handle_physdma_read(struct hpsb_host *host, int nodeid, quadlet_t *data,
-                                    u64 addr, unsigned int length, u16 flags);
+                                    u64 addr, size_t length, u16 flags);
 #endif


static int sbp2_handle_physdma_write(struct hpsb_host *host, int nodeid, int destid, quadlet_t *data,
                                     u64 addr, size_t length, u16 flags)
{


-- 
USB is for mice, FireWire is for men!



