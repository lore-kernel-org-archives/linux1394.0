Message-ID: <441F3258.5020605@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: found a kernel ?bug? causing libavc to fail...
References: <441F1B47.1070807@joow.be>
In-Reply-To: <441F1B47.1070807@joow.be>
Content-Type: multipart/mixed;
 boundary="------------050109000302000207090805"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 20 14:54:00 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: freebob-devel@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------050109000302000207090805
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Pieter Palmers wrote:

> ...

> So now on to solving this... (ideas are welcome).
>
> I think it is possible to implement a workaround in libavc, but maybe 
> this problem has consequences for other raw1394 users too.
>
This patch works around the problem for libavc1394. It should apply 
against current libavc1394 CVS.

The serialization problem still isn't solved.
I see three candidate options to solve this:
(1) Make sure that only one fcp handler can be registered for a 
controller card.
(2) Dispatch all fcp responses to all fcp handlers registered.
(3) Another option would be to make FCP handling a 'blocking' routine in 
libraw1394. After all, it is a transaction. That would incorporate the 
callback into libraw1394. Are there any other uses to this callback 
other than receving responses to FCP requests? Can it also be used to 
implement FCP listening for requests from other devices?

my vote would go to option 3, as that's the best guarantee that things 
will work correctly.

Pieter

--------------050109000302000207090805
Content-Type: text/x-patch;
 name="fix_out_of_order_event_queueing.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="fix_out_of_order_event_queueing.patch"

? INSTALL
? Makefile
? Makefile.in
? aclocal.m4
? autom4te.cache
? config.guess
? config.h
? config.h.in
? config.log
? config.status
? config.sub
? configure
? depcomp
? fix_out_of_order_event_queueing.patch
? install-sh
? libavc1394.pc
? libavc1394.spec
? libtool
? ltmain.sh
? missing
? stamp-h1
? common/.deps
? common/.libs
? common/Makefile
? common/Makefile.in
? common/libraw1394util.la
? common/raw1394util.lo
? libavc1394/.deps
? libavc1394/.libs
? libavc1394/Makefile
? libavc1394/Makefile.in
? libavc1394/avc1394_internal.lo
? libavc1394/avc1394_simple.lo
? libavc1394/avc1394_vcr.lo
? libavc1394/libavc1394.la
? librom1394/.deps
? librom1394/.libs
? librom1394/Makefile
? librom1394/Makefile.in
? librom1394/librom1394.la
? librom1394/rom1394_internal.lo
? librom1394/rom1394_main.lo
? test/.deps
? test/.libs
? test/Makefile
? test/Makefile.in
? test/avc_vcr
? test/dvcont
? test/mkrfc2734
? test/romtest
? test/setrom
Index: libavc1394/avc1394_simple.c
===================================================================
RCS file: /cvsroot/libavc1394/libavc1394/libavc1394/avc1394_simple.c,v
retrieving revision 1.18
diff -u -r1.18 avc1394_simple.c
--- libavc1394/avc1394_simple.c	4 Jul 2005 00:51:36 -0000	1.18
+++ libavc1394/avc1394_simple.c	20 Mar 2006 22:41:06 -0000
@@ -111,11 +111,15 @@
 			continue;
 		}
 	
-		if ( poll( &raw1394_poll, 1, AVC1394_POLL_TIMEOUT) > 0 ) {
-			if (raw1394_poll.revents & POLLIN) {
-				raw1394_loop_iterate(handle);
-				response = ntohl(fr.data[0]);
+		if(fr.length==0) { // only poll if the receive handler hasn't been called yet
+			if ( poll( &raw1394_poll, 1, AVC1394_POLL_TIMEOUT) > 0 ) {
+				if (raw1394_poll.revents & POLLIN) {
+					raw1394_loop_iterate(handle);
+					response = ntohl(fr.data[0]);
+				}
 			}
+		} else {
+			response = ntohl(fr.data[0]);
 		}
 		if (response != 0) {
 			while (AVC1394_MASK_RESPONSE(response) == AVC1394_RESPONSE_INTERIM) {
@@ -185,14 +189,18 @@
 			continue;
 		}
 	
-		if ( poll( &raw1394_poll, 1, AVC1394_POLL_TIMEOUT) > 0 ) {
-			if (raw1394_poll.revents & POLLIN) {
-				raw1394_loop_iterate(handle);
-				response = fr->data;
-				ntohl_block(response, fr->length);
+		if(fr->length==0) { // only poll if the receive handler hasn't been called yet
+			if ( poll( &raw1394_poll, 1, AVC1394_POLL_TIMEOUT) > 0 ) {
+				if (raw1394_poll.revents & POLLIN) {
+					raw1394_loop_iterate(handle);
+					response = fr->data;
+					ntohl_block(response, fr->length);
+				}
 			}
+		} else {
+			response = fr->data;
+			ntohl_block(response, fr->length);
 		}
-
 		if (response != NULL) {
 			while (AVC1394_MASK_RESPONSE(response[0]) == AVC1394_RESPONSE_INTERIM) {
 #ifdef DEBUG

--------------050109000302000207090805--



