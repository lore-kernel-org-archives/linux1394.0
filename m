Message-Id: <200210270126.g9R1QKvZ001299@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: small addition to modinfo ieee1394
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 26 18:27:03 2002
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Index: ./csr.c
===================================================================
--- ./csr.c
+++ ./.svn/tmp/csr.c.62332.00001.tmp    Sun Oct 27 02:20:24 2002
@@ -28,7 +28,7 @@
 /* Module Parameters */
 /* this module parameter can be used to disable mapping of the FCP registers */
 MODULE_PARM(fcp,"i");
-MODULE_PARM_DESC(fcp, "FCP-registers");
+MODULE_PARM_DESC(fcp, "Map FCP registers (default = 1, disable = 0).");
 static int fcp = 1;
 
 static u16 csr_crc16(unsigned *data, int length)


-- 
Stefan Richter
-=====-=--=- =-=- ==-==
http://arcgraph.de/sr/




