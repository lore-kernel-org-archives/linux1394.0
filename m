From: Jim Radford <radford@indigita.com>
Subject: [PATCH] oops on iso_init without port open
Message-ID: <20030803032856.GA11468@indigita.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug  2 20:30:14 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Hi Ben,

I got an oops when doing an RAW1394_IOC_ISO_RECV_INIT ioctl on
/dev/raw1394 without first doing RAW1394_REQ_SET_CARD.  This should
keep it from happening.

-Jim

Index: iso.c
===================================================================
--- iso.c       (revision 1020)
+++ iso.c       (working copy)
@@ -46,6 +46,9 @@
        struct hpsb_iso *iso;
        int dma_direction;

+    if (!host)
+        return NULL;
+
        /* make sure driver supports the ISO API */
        if (!host->driver->isoctl) {
                printk(KERN_INFO "ieee1394: host driver '%s' does not support the rawiso API\n",



