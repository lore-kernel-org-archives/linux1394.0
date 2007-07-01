Date: Sun, 1 Jul 2007 13:54:57 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 3/6] firewire: fw-sbp2: memset wants string.h
In-Reply-To: <tkrat.87247da8690c22ca@s5r6.in-berlin.de>
Message-ID: <tkrat.51eb2a48e3ce9160@s5r6.in-berlin.de>
References: <tkrat.11d404574f2001db@s5r6.in-berlin.de>
	<tkrat.d38eecdf453c8f84@s5r6.in-berlin.de>
	<tkrat.87247da8690c22ca@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/fw-sbp2.c |    1 +
 1 file changed, 1 insertion(+)

Index: linux/drivers/firewire/fw-sbp2.c
===================================================================
--- linux.orig/drivers/firewire/fw-sbp2.c
+++ linux/drivers/firewire/fw-sbp2.c
@@ -36,6 +36,7 @@
 #include <linux/scatterlist.h>
 #include <linux/dma-mapping.h>
 #include <linux/blkdev.h>
+#include <linux/string.h>
 #include <linux/timer.h>
 
 #include <scsi/scsi.h>

-- 
Stefan Richter
-=====-=-=== -=== ----=
http://arcgraph.de/sr/




