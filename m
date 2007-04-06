Date: Fri, 6 Apr 2007 19:57:42 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] add missing include to csr1212.c
In-Reply-To: <tkrat.06b24de2b89353e3@s5r6.in-berlin.de>
Message-ID: <tkrat.1661313b65423803@s5r6.in-berlin.de>
References: <tkrat.a0e98029eed77020@s5r6.in-berlin.de>
	<tkrat.06b24de2b89353e3@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This will be rolled into patch "ieee1394: drop csr1212's support for
external compilation".

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Index: linux/drivers/ieee1394/csr1212.c
===================================================================
--- linux.orig/drivers/ieee1394/csr1212.c
+++ linux/drivers/ieee1394/csr1212.c
@@ -35,6 +35,7 @@
 
 #include <linux/errno.h>
 #include <linux/kernel.h>
+#include <linux/string.h>
 #include <asm/bug.h>
 #include <asm/byteorder.h>
 

-- 
Stefan Richter
-=====-=-=== -=-- --==-
http://arcgraph.de/sr/




