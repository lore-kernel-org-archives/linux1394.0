Message-Id: <200210191727.g9JHRRAO022220@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: unresolved symbols in rev 616 + 2.4.19
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 19 10:28:02 2002
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

ieee1394_transactions.c: In function `hpsb_free_tlabel':
ieee1394_transactions.c:225: warning: implicit declaration of function `__clear_bit'

nodemgr.c: In function `raw1394_read_proc':
nodemgr.c:108: warning: implicit declaration of function `sem_getcount'

depmod: *** Unresolved symbols in /lib/modules/2.4.19test/kernel/drivers/ieee1394-616/ieee1394.o
depmod:         __clear_bit
depmod:         sem_getcount
-- 
Stefan Richter
-=====-=--=- =-=- =--==
http://arcgraph.de/sr/




