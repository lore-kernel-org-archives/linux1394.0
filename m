Message-Id: <200601260822.k0Q8Mmc13066@mail.macqel.be>
Subject: valgrind and raw1394
From: "Philippe De Muyter" <phdm@localhost>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 26 00:24:01 2006
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

Valgrind is a powerful tool to debug memory leaks and accesses to uninitialised
memory and probably other things too.

I just spent one day using valgrind trying to debug a possible problem
in libdc1394 or in my application to eventually discover it is a design
bug in the raw1394 interface.

First, here is what valgrind said :

==6205== Conditional jump or move depends on uninitialised value(s)
==6205==    at 0x1C214262: GetConfigROMTaggedRegister (dc1394_control.c:740)
==6205==    by 0x1C214D63: dc1394_get_camera_info (dc1394_control.c:1234)
==6205==    by 0x1C2143D1: dc1394_get_camera_nodes (dc1394_control.c:803)

Actually, the "uninitialised" value, was a value obtained by `raw1394_read'.

When one looks at the source of `raw1394_read', one sees that libraw1394
effectively does not read into the `buffer' parameter and does not assign
any value to the `buffer' parameter of raw_read.  So valgrind is right.

Actually. the `buffer' is filled INDIRECTLY by a `read' system-call !!!!!
I explain : the system call

	if (read(handle->fd, &req, sizeof(req)) < 0)

at libraw1394-1.2.0/src/eventloop.c:40

does not only fill `req', but fills also an unrelated buffer whose address
was given in a previous `write' system-call !!!

This confuses valgrind, as it does not comply with the POSIX definition
of the read system-call.   This could perhaps also crash the kernel if
an invalid address was given (I did not try that).

Below is a temporary hack to calm valgrind.

Philippe

--- libraw1394-1.2.0/src/readwrite.cbk	2004-11-11 00:39:00.000000000 +0100
+++ libraw1394-1.2.0/src/readwrite.c	2006-01-26 09:00:17.000000000 +0100
@@ -47,6 +47,17 @@
         req.length = length;
         req.recvb = ptr2int(buffer);
 
+	/* The actual read into buffer happens indirectly in the
+	** read syscall to req (see raw1394_loop_iterate in src/eventloop.c
+	** & linux/drivers/ieee1394/raw1394.c.
+	** This is ugly and defeats valgrind's checking because it does
+	** not see any instruction or system call modifying buffer.
+	** As a temporary workaround for valgrind, fill the buffer here.
+	** A proper fix would be to change the libraw1394/driver interface
+	** to e.g. request an explicit read to fill the buffer when needed.
+	** 2006-01-23 phdm@localhost
+	*/
+	memset(buffer, 0, length);
         return (int)write(handle->fd, &req, sizeof(req));
 }
 
--- libraw1394-1.2.0/src/eventloop.cbk	2004-11-11 00:49:24.000000000 +0100
+++ libraw1394-1.2.0/src/eventloop.c	2006-01-23 13:37:59.000000000 +0100
@@ -32,6 +32,11 @@
         struct raw1394_request req;
         int retval = 0, channel;
 
+	/*
+	** This does not only fill req, but also the buffer of length
+	** req.length pointed by req.recvb in the answer.
+	** I doubt that is POSIX-compliant phdm@localhost 2006-01-23
+	*/
         if (read(handle->fd, &req, sizeof(req)) < 0) {
                 return -1;
         }



