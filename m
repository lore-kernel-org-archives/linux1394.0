From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 1/7 take_2] ieee1394: extend lowlevel API for address range
 properties
In-Reply-To: <tkrat.d2b95bbf82be6a24@s5r6.in-berlin.de>
Message-ID: <tkrat.ef33717d71fc154f@s5r6.in-berlin.de>
References: <tkrat.2c541162432ec304@s5r6.in-berlin.de>
 <tkrat.d2b95bbf82be6a24@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 23 05:32:06 2006
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>

ieee1394: extend lowlevel API for address range properties

Host adapter hardware imposes certain restrictions and features on
address ranges.  Instead of hard-wire such ranges into the ieee1394
core or even into protocol drivers, let lowlevel drivers specify
these ranges via struct hpsb_host.

Patch "ohci1394: set address range properties" must be applied too,
else hpsb_allocate_and_register_addrspace() won't work properly.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
no change since first take

Index: linux-2.6.17-rc1/drivers/ieee1394/hosts.h
===================================================================
--- linux-2.6.17-rc1.orig/drivers/ieee1394/hosts.h	2006-04-14 13:20:46.000000000 +0200
+++ linux-2.6.17-rc1/drivers/ieee1394/hosts.h	2006-04-15 21:51:49.000000000 +0200
@@ -73,6 +73,8 @@ struct hpsb_host {
 	unsigned int config_roms;
 
 	struct list_head addr_space;
+	u64 low_addr_space;	/* upper bound of physical DMA area */
+	u64 middle_addr_space;	/* upper bound of posted write area */
 };
 
 
Index: linux-2.6.17-rc1/drivers/ieee1394/highlevel.c
===================================================================
--- linux-2.6.17-rc1.orig/drivers/ieee1394/highlevel.c	2006-04-08 09:14:24.000000000 +0200
+++ linux-2.6.17-rc1/drivers/ieee1394/highlevel.c	2006-04-15 21:51:49.000000000 +0200
@@ -312,8 +312,10 @@ u64 hpsb_allocate_and_register_addrspace
 		return retval;
 	}
 
+	/* default range,
+	 * avoids controller's posted write area (see OHCI 1.1 clause 1.5) */
 	if (start == ~0ULL && end == ~0ULL) {
-		start = CSR1212_ALL_SPACE_BASE + 0xffff00000000ULL;  /* ohci1394.c limit */
+		start = host->middle_addr_space;
 		end = CSR1212_ALL_SPACE_END;
 	}
 





