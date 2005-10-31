Message-Id: <200510312125.j9VLP8WZ001592@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 7/7] ieee1394: remove unused macros from dv1394 and
 video1394
In-Reply-To: <43668952.6010708@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 31 13:26:20 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bcollins@debian.org, scjody@modernduck.com, dan@dennedy.org

Remove definitions of unreferenced macros virt_to_page and vmalloc_32 from
dv1394 and video1394.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 dv1394.c    |    9 ---------
 video1394.c |    8 --------
 2 files changed, 17 deletions(-)

diff -uprN -X linux-2.6.14-git3/Documentation/dontdiff linux-2.6.14-git3/drivers/ieee1394+kzalloc/dv1394.c linux-2.6.14-git3/drivers/ieee1394/dv1394.c
--- linux-2.6.14-git3/drivers/ieee1394+kzalloc/dv1394.c	2005-10-31 20:42:11.000000000 +0100
+++ linux-2.6.14-git3/drivers/ieee1394/dv1394.c	2005-10-31 20:51:11.000000000 +0100
@@ -123,15 +123,6 @@
 
 #include "ohci1394.h"
 
-#ifndef virt_to_page
-#define virt_to_page(x) MAP_NR(x)
-#endif
-
-#ifndef vmalloc_32
-#define vmalloc_32(x) vmalloc(x)
-#endif
-
-
 /* DEBUG LEVELS:
    0 - no debugging messages
    1 - some debugging messages, but none during DMA frame transmission
diff -uprN -X linux-2.6.14-git3/Documentation/dontdiff linux-2.6.14-git3/drivers/ieee1394+kzalloc/video1394.c linux-2.6.14-git3/drivers/ieee1394/video1394.c
--- linux-2.6.14-git3/drivers/ieee1394+kzalloc/video1394.c	2005-10-31 19:50:17.000000000 +0100
+++ linux-2.6.14-git3/drivers/ieee1394/video1394.c	2005-10-31 20:51:25.000000000 +0100
@@ -77,14 +77,6 @@
 
 #define ISO_CHANNELS 64
 
-#ifndef virt_to_page
-#define virt_to_page(x) MAP_NR(x)
-#endif
-
-#ifndef vmalloc_32
-#define vmalloc_32(x) vmalloc(x)
-#endif
-
 struct it_dma_prg {
 	struct dma_cmd begin;
 	quadlet_t data[4];





