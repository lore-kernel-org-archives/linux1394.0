Message-ID: <47EA5BA2.9020704@southpole.se>
Date: Wed, 26 Mar 2008 15:20:18 +0100
From: Jonas Bonn <jonas@southpole.se>
MIME-Version: 1.0
Subject: [PATCH] [libraw1394] Check for EINTR in loop_iterate
Content-Type: multipart/mixed; boundary="------------060604030204070001010003"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: dan@dennedy.org

This is a multi-part message in MIME format.
--------------060604030204070001010003
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

The following concerns libraw1394:

The function raw1394_loop_iterate should check for EINTR if the read 
primitive returns -1.  Failing to do so can cause things to get out of 
sync as the req.tag will be returned on a subsequent call, AFTER the 
memory it references has been recycled.

Error sequence example:

raw1394_read:
	declares raw1394_reqhandle "rh" locally
	raw1394_read_start is called, rh is stored in "tag"
raw1394_loop_iterate:
	read is interrupted, e.g. by SIGCHLD
	returns
raw1394_read:
	returns, thus freeing "rh"

On subsequent read, raw1394_loop_iterate will get the previous "rh" in 
req.tag; as this reqhandle is no longer valid, bad things may happen (I 
was seeing a segfault).

The attached patch rectifies this and works for me.

/Jonas


--------------060604030204070001010003
Content-Type: text/x-diff;
 name="iterate.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="iterate.patch"

Index: src/eventloop.c
===================================================================
--- src/eventloop.c	(revision 176)
+++ src/eventloop.c	(working copy)
@@ -21,6 +21,7 @@
 #include <config.h>
 #include <unistd.h>
 #include <byteswap.h>
+#include <errno.h>
 
 #include "raw1394.h"
 #include "kernel-raw1394.h"
@@ -32,8 +33,8 @@
         struct raw1394_request req;
         int retval = 0, channel;
 
-        if (read(handle->fd, &req, sizeof(req)) < 0) {
-                return -1;
+        while (read(handle->fd, &req, sizeof(req)) < 0) {
+                if (errno != EINTR) return -1;
         }
 
         switch (req.type) {

--------------060604030204070001010003--




