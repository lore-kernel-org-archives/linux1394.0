Subject: RE: valgrind and libraw1394
From: Jon Schewe <jon.schewe@honeywell.com>
In-Reply-To: <1177512710.23048.165.camel@mn65-eggplant.htc.honeywell.com>
References: <BBAE756DD108364190F99D76BF1B41010783F9@srv-com-1-bode.bode.local>
	<1177512710.23048.165.camel@mn65-eggplant.htc.honeywell.com>
Date: Wed, 25 Apr 2007 12:12:41 -0500
Message-Id: <1177521161.23048.179.camel@mn65-eggplant.htc.honeywell.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Below are the diffs against version 1.2.1 for the changes that I made to
keep valgrind happy.  Let me know what you think, they're pretty simple
changes.  You will need to include valgrind/memcheck.h and
valgrind/valgrind.h in your distribution or have autoconf check for
these at compile time.  Compiling the macros in and then distributing to
a system without valgrind will work just fine.

--- ./src/readwrite.c.orig	2004-11-10 17:39:00.000000000 -0600
+++ ./src/readwrite.c	2007-04-25 11:36:07.184791000 -0500
@@ -30,6 +30,7 @@
 #include "kernel-raw1394.h"
 #include "raw1394_private.h"
 
+#include <valgrind/memcheck.h>
 
 int raw1394_start_read(struct raw1394_handle *handle, nodeid_t node,
                        nodeaddr_t addr, size_t length, quadlet_t
*buffer,
@@ -218,13 +219,16 @@
                                         &sd };
\
         int err = 0
 
-#define SYNCFUNC_BODY                                 \
+#define SYNCFUNC_BODY_WO_RETURN                       \
         while (!sd.done) {                            \
                 if (err < 0) return err;              \
                 err = raw1394_loop_iterate(handle);   \
         }                                             \
         handle->err = sd.errcode;                     \
-        errno = raw1394_errcode_to_errno(sd.errcode); \
+        errno = raw1394_errcode_to_errno(sd.errcode);
+
+#define SYNCFUNC_BODY                                 \
+        SYNCFUNC_BODY_WO_RETURN                       \
         return (errno ? -1 : 0)
 
 int raw1394_read(struct raw1394_handle *handle, nodeid_t node,
nodeaddr_t addr,
@@ -235,7 +239,13 @@
         err = raw1394_start_read(handle, node, addr, length, buffer, 
                                  (unsigned long)&rh);
 
-        SYNCFUNC_BODY;
+        SYNCFUNC_BODY_WO_RETURN;
+        // let valgrind know what's going on
+        if(!errno) {
+          VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(buffer, length);
+        }
+           
+        return (errno ? -1 : 0);
 }
 
 int raw1394_write(struct raw1394_handle *handle, nodeid_t node,
nodeaddr_t addr,
@@ -258,7 +268,13 @@
         err = raw1394_start_lock(handle, node, addr, extcode, data,
arg, result,
                                  (unsigned long)&rh);
 
-        SYNCFUNC_BODY;
+        SYNCFUNC_BODY_WO_RETURN;
+        // let valgrind know what's going on
+        if(!errno) {
+          VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE(result,
sizeof(quadlet_t));
+        }
+           
+        return (errno ? -1 : 0);
 }
 
 int raw1394_lock64(struct raw1394_handle *handle, nodeid_t node,
nodeaddr_t addr,




________________________________________________________________________

http://lug.htc.honeywell.com/people/jschewe [Honeywell Intranet Only]
Help Jen and I fight cancer by donating to the Leukemia & Lymphomia
Society
Here's our website: http://www.active.com/donate/tntmn/tntmnJSchewe
*My views may not represent those of my empoyers



