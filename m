From: Jonathan Hitchcock <vhata-firewire@rucus.ru.ac.za>
Subject: Verbose debug patch
Message-ID: <20021031190851.GB20515@rucus.ru.ac.za>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 31 11:10:10 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Um, for what it's worth, here's a quick patch to make ieee1394 compile
with VERBOSEDEBUG set:

--- drivers/ieee1394/nodemgr.old	2002-10-31 20:59:27.000000000
+0200
+++ drivers/ieee1394/nodemgr.c	2002-10-31 20:59:31.000000000 +0200
@@ -1299,11 +1299,12 @@
 		}
 	}
 
-	if (hi != NULL)
+	if (hi != NULL) {
 #ifdef CONFIG_IEEE1394_VERBOSEDEBUG
 	HPSB_DEBUG ("NodeMgr: Processing host reset for %s",
                                               host->driver->name);
 #endif
 		up(&hi->reset_sem);
+   }
 	else
 		HPSB_ERR ("NodeMgr: could not process reset of
                                               non-existent host");

Cheers,
-Jonathan

-- 
Vhata Vas Hyah...
----------------------------------------------------------------------
Export of this email from the United States of America is assumed to
require a specific license from the United States Government.  It is
the responsibility of any person or organization contemplating export
to obtain such a license before exporting.
----------------------------------------------------------------------



