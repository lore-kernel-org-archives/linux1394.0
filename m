Message-ID: <4433EC88.6030605@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: [patch] libavc1394 fix for improper handling of INTERIM responses
Content-Type: multipart/mixed;
 boundary="------------020009020708060600070400"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  5 09:13:07 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Dan Dennedy <dan@dennedy.org>

This is a multi-part message in MIME format.
--------------020009020708060600070400
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

The response data of a response after an INTERIM response is discarded 
in the receive handler. this patch fixes this.

Pieter

--------------020009020708060600070400
Content-Type: text/x-patch;
 name="interim.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="interim.patch"

? .deps
? .libs
? Makefile
? Makefile.in
? avc1394_internal.lo
? avc1394_simple.lo
? avc1394_vcr.lo
? interim.patch
? libavc1394.la
Index: avc1394_simple.c
===================================================================
RCS file: /cvsroot/libavc1394/libavc1394/libavc1394/avc1394_simple.c,v
retrieving revision 1.19
diff -u -r1.19 avc1394_simple.c
--- avc1394_simple.c	23 Mar 2006 07:04:58 -0000	1.19
+++ avc1394_simple.c	5 Apr 2006 16:12:21 -0000
@@ -129,6 +129,9 @@
 #ifdef DEBUG
 				fprintf(stderr,"INTERIM\n");
 #endif
+				response = 0;
+				fr.length = 0;
+
 				if ( poll( &raw1394_poll, 1, AVC1394_POLL_TIMEOUT) > 0 ) {
 					if (raw1394_poll.revents & POLLIN) {
 						raw1394_loop_iterate(handle);
@@ -212,6 +215,9 @@
 #ifdef DEBUG
 				fprintf(stderr,"INTERIM\n");
 #endif
+				response = NULL;
+				fr->length = 0;
+
 				if ( poll( &raw1394_poll, 1, AVC1394_POLL_TIMEOUT) > 0 ) {
 					if (raw1394_poll.revents & POLLIN) {
 						raw1394_loop_iterate(handle);

--------------020009020708060600070400--



