In-Reply-To: <4577B338.6060004@s5r6.in-berlin.de>
References: <mailman.0.1165452724.10472.linux1394-devel@lists.sourceforge.net>
	<8C871747-EAF5-4619-99C5-DFCD5C84257B@dyne.org>
	<4577B338.6060004@s5r6.in-berlin.de>
Mime-Version: 1.0 (Apple Message framework v752.2)
Message-Id: <31C1B7F3-18E4-447F-AF05-2EEDB1B852C2@dyne.org>
From: xant <xant@dyne.org>
Subject: [PATCH 2.6.18 1/1] ieee1394: modified csr1212_key_id_type_map to
	support lisight
Date: Fri, 8 Dec 2006 00:53:24 +0100
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>

From: Andrea Guzzo <xant@xant.net>

This patch applies a little change in csr1212.c to fix iSight  
(firewire digital camera) related issues
(but maybe other firewire devices could also need such modification)
The actual implementation of the "csr1212_key_id_type_map" table  
doesn't support some
node types used by the iSight for the audio unit. This limit makes  
the csr
scanning routine to never see the audio unit node , and consequently  
the iSight driver probe()
routine to be never called  and there is no way to hook an isight  
device when it is inserted.

Signed-off-by: Andrea Guzzo <xant@xant.net>

---
--- drivers/ieee1394/csr1212.c.orig     2006-12-08 00:11:49.000000000  
+0100
+++ drivers/ieee1394/csr1212.c  2006-12-08 00:12:08.000000000 +0100
@@ -47,14 +47,14 @@
#define __D (1 << CSR1212_KV_TYPE_DIRECTORY)
#define __L (1 << CSR1212_KV_TYPE_LEAF)
static const u_int8_t csr1212_key_id_type_map[0x30] = {
-       0,                      /* Reserved */
+       __C,                    /* used by Apple iSight */
         __D | __L,              /* Descriptor */
         __I | __D | __L,        /* Bus_Dependent_Info */
         __I | __D | __L,        /* Vendor */
         __I,                    /* Hardware_Version */
         0, 0,                   /* Reserved */
-       __D | __L,              /* Module */
-       0, 0, 0, 0,             /* Reserved */
+       __D | __L | __I,        /* Module */
+       __I, 0, 0, 0,           /* used by Apple iSight, Reserved */
         __I,                    /* Node_Capabilities */
         __L,                    /* EUI_64 */
         0, 0, 0,                /* Reserved */




