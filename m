Date: Sun, 23 Jul 2006 22:42:40 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] ieee1394: remove #include <asm/semaphore.h>
Message-ID: <tkrat.8de68d8931ef4be8@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>, Andrew Morton <akpm@osdl.org>, Ben Collins <bcollins@ubuntu.com>

These includes in ieee1394_core and eth1394 are obsolete.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/ieee1394/eth1394.c       |    1 -
 drivers/ieee1394/ieee1394_core.c |    1 -
 drivers/ieee1394/ieee1394_core.h |    1 -
 3 files changed, 3 deletions(-)

I somehow forgot these during my previous API conversions and header
cleanups.

Index: linux/drivers/ieee1394/ieee1394_core.h
===================================================================
--- linux.orig/drivers/ieee1394/ieee1394_core.h	2006-07-02 23:10:30.000000000 +0200
+++ linux/drivers/ieee1394/ieee1394_core.h	2006-07-20 23:37:07.000000000 +0200
@@ -7,7 +7,6 @@
 #include <linux/skbuff.h>
 #include <linux/types.h>
 #include <asm/atomic.h>
-#include <asm/semaphore.h>
 
 #include "hosts.h"
 #include "ieee1394_types.h"
Index: linux/drivers/ieee1394/ieee1394_core.c
===================================================================
--- linux.orig/drivers/ieee1394/ieee1394_core.c	2006-07-02 23:10:30.000000000 +0200
+++ linux/drivers/ieee1394/ieee1394_core.c	2006-07-20 23:37:24.000000000 +0200
@@ -35,7 +35,6 @@
 #include <linux/kthread.h>
 
 #include <asm/byteorder.h>
-#include <asm/semaphore.h>
 
 #include "ieee1394_types.h"
 #include "ieee1394.h"
Index: linux/drivers/ieee1394/eth1394.c
===================================================================
--- linux.orig/drivers/ieee1394/eth1394.c	2006-07-20 23:38:24.000000000 +0200
+++ linux/drivers/ieee1394/eth1394.c	2006-07-20 23:38:43.000000000 +0200
@@ -64,7 +64,6 @@
 #include <linux/ethtool.h>
 #include <asm/uaccess.h>
 #include <asm/delay.h>
-#include <asm/semaphore.h>
 #include <net/arp.h>
 
 #include "config_roms.h"





