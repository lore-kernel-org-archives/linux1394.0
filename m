From: Olaf Hering <olh@suse.de>
Subject: missing prototypes in branches/linux-2.4/csr.c
Message-ID: <20030827145445.GA26455@suse.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug 27 07:55:17 2003
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Manfred Weihs <weihs@ict.tuwien.ac.at>

This is required on ia64.


Index: branches/linux-2.4/csr.c
===================================================================
--- branches/linux-2.4/csr.c    (revision 1040)
+++ branches/linux-2.4/csr.c    (working copy)
@@ -20,6 +20,8 @@
 #include <linux/string.h>
 #include <linux/module.h> /* needed for MODULE_PARM */
 #include <linux/param.h>
+#include <linux/spinlock.h>
+#include <asm/system.h>

 #include "ieee1394_types.h"
 #include "hosts.h"



-- 
USB is for mice, FireWire is for men!

sUse lINUX ag, nÜRNBERG



