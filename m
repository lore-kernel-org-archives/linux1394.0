From: "Randy.Dunlap" <rddunlap@osdl.org>
Subject: [PATCH] fix printk parameter types
Message-Id: <20030827220016.08c6eed0.rddunlap@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug 27 22:03:02 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: akpm@osdl.org, bcollins@debian.org

Please apply.

patch_name:	fw_printk_sizes.patch
patch_version:	2003-08-27.18:16:22
author:		Randy.Dunlap <rddunlap@osdl.org>
description:	ieee1394: fix gcc warnings of incorrect printk
		parameter types;
product:	Linux
product_versions: 260-test4
maintainer:	bcollins@debian.org
diffstat:	=
 drivers/ieee1394/ieee1394_transactions.c |    2 +-
 drivers/ieee1394/raw1394.c               |    4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)


diff -Naur ./drivers/ieee1394/ieee1394_transactions.c~fwsizet ./drivers/ieee1394/ieee1394_transactions.c
--- ./drivers/ieee1394/ieee1394_transactions.c~fwsizet	Fri Aug 22 16:53:54 2003
+++ ./drivers/ieee1394/ieee1394_transactions.c	Wed Aug 27 09:50:01 2003
@@ -580,7 +580,7 @@
 	u16 specifier_id_hi = (specifier_id & 0x00ffff00) >> 8;
 	u8 specifier_id_lo = specifier_id & 0xff;
 
-	HPSB_VERBOSE("Send GASP: channel = %d, length = %d", channel, length);
+	HPSB_VERBOSE("Send GASP: channel = %d, length = %Zd", channel, length);
 
 	length += 8;
 
diff -Naur ./drivers/ieee1394/raw1394.c~fwsizet ./drivers/ieee1394/raw1394.c
--- ./drivers/ieee1394/raw1394.c~fwsizet	Fri Aug 22 16:50:56 2003
+++ ./drivers/ieee1394/raw1394.c	Wed Aug 27 09:52:13 2003
@@ -892,7 +892,7 @@
         struct arm_request_response *arm_req_resp = NULL;
 
         DBGMSG("arm_read  called by node: %X"
-              "addr: %4.4x %8.8x length: %u", nodeid,
+              "addr: %4.4x %8.8x length: %Zu", nodeid,
               (u16) ((addr >>32) & 0xFFFF), (u32) (addr & 0xFFFFFFFF),
               length);
         spin_lock(&host_info_lock);
@@ -1028,7 +1028,7 @@
         struct arm_request_response *arm_req_resp = NULL;
 
         DBGMSG("arm_write called by node: %X"
-              "addr: %4.4x %8.8x length: %u", nodeid,
+              "addr: %4.4x %8.8x length: %Zu", nodeid,
               (u16) ((addr >>32) & 0xFFFF), (u32) (addr & 0xFFFFFFFF),
               length);
         spin_lock(&host_info_lock);


--
~Randy



