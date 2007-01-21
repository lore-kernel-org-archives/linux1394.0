Date: Sun, 21 Jan 2007 20:46:45 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 3/7] firewire: fix failure path in ohci_enable_phys_dma
In-Reply-To: <tkrat.f8892943ba94d712@s5r6.in-berlin.de>
Message-ID: <tkrat.a3b6e0641734c048@s5r6.in-berlin.de>
References: <tkrat.f8892943ba94d712@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

"goto out" happens with the lock taken.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Index: linux/drivers/firewire/fw-ohci.c
===================================================================
--- linux.orig/drivers/firewire/fw-ohci.c	2007-01-19 11:59:42.000000000 +0100
+++ linux/drivers/firewire/fw-ohci.c	2007-01-19 12:12:38.000000000 +0100
@@ -850,10 +850,8 @@ ohci_enable_phys_dma(struct fw_card *car
 			  1 << (node_id - 32));
 	}
 	flush_writes(ohci);
-
-	spin_unlock_irqrestore(&ohci->lock, flags);
-
  out:
+	spin_unlock_irqrestore(&ohci->lock, flags);
 	return retval;
 }
 


-- 
Stefan Richter
-=====-=-=== ---= =-=-=
http://arcgraph.de/sr/




