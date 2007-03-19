Date: Mon, 19 Mar 2007 19:25:39 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] firewire: add includes for sem and rw_sem
In-Reply-To: <11743186361067-git-send-email-krh@redhat.com>
Message-ID: <tkrat.c0fdb0ecd9123743@s5r6.in-berlin.de>
References: <11743186361067-git-send-email-krh@redhat.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

as a precaution.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Index: linux-2.6.21-rc4/drivers/firewire/fw-device.c
===================================================================
--- linux-2.6.21-rc4.orig/drivers/firewire/fw-device.c
+++ linux-2.6.21-rc4/drivers/firewire/fw-device.c
@@ -26,6 +26,8 @@
 #include <linux/device.h>
 #include <linux/delay.h>
 #include <linux/idr.h>
+#include <linux/rwsem.h>
+#include <asm/semaphore.h>
 #include "fw-transaction.h"
 #include "fw-topology.h"
 #include "fw-device.h"


-- 
Stefan Richter
-=====-=-=== --== =--==
http://arcgraph.de/sr/




