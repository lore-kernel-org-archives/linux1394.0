Message-Id: <6.2.0.14.2.20050701120402.031edd70@pop3>
From: Matthew Marks <matthew@rd.bbc.co.uk>
Subject: Patch to suppress warnings in libiec61883
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul  1 04:19:55 2005
Content-Type: text/plain; charset="us-ascii"; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello list.  I am polling for streams appearing on connected devices, and 
keep getting annoying warnings, so here's a simple patch which I think 
would be useful to stop them.  Define QUIET to suppress the warnings.

--- src/iec61883-private.h~     2005-04-08 19:10:36.000000000 +0100
+++ src/iec61883-private.h      2005-07-01 11:41:09.951420856 +0100
@@ -33,7 +33,11 @@
  #else
  #define DEBUG(s, args...)
  #endif
+#ifndef QUIET
  #define WARN(s, args...) {fprintf(stderr, "libiec61883 warning: " s "\n", 
## args);}
+#else
+#define WARN(s, args...) {}
+#endif
  #define FAIL(s, args...) {fprintf(stderr, "libiec61883 error: " s "\n", 
## args);return(-1);}

  /*

Please cc me with any responses as I am not subscribed to the list.  Thank you.

Matthew 




