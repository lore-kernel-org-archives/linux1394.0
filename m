From: Jim Westfall <jwestfall@surrealistic.net>
Subject: libraw1394 raw1394_errcode_to_errno() crash
Message-ID: <20050226065524.GE90380@surrealistic.net>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="J2SCkAp4GZ/dPZZf"
Content-Disposition: inline
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 25 23:00:34 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--J2SCkAp4GZ/dPZZf
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi

I am getting a reproduceable crash in raw1394_errcode_to_errno().  I am 
running 2.6.10 on a ppc, with current svn of libraw1394.

(gdb) run
Starting program:
/home/mythtv/build/libiec61883/trunk/examples/.libs/plugreport
Host Adapter 0
==============

Node 0 GUID 0x0011060000004b2f
------------------------------
libiec61883 error: error reading oMPR
libiec61883 error: error reading iMPR

Program received signal SIGSEGV, Segmentation fault.
0x0ffad6d4 in raw1394_errcode_to_errno (errcode=268106828) at errors.c:69
69                              return ack2errno[raw1394_get_ack(errcode)];
(gdb)


pretty straight forward crash, the value returned by 
raw1394_get_ack(errcode) is greater then the size of the ack2errno array.

I added some debugging statements to see what the values where (patch 
attached).  Here is a sample run with that.

ppc examples # ./plugreport
Host Adapter 0
==============

Node 0 GUID 0x0011060000004b2f
------------------------------
libiec61883 error: error reading oMPR
libiec61883 error: error reading iMPR
Invalid raw1394_get_ack(0xfc000f) = 0xfc
Invalid raw1394_get_ack(0xfc000f) = 0xfc

Node 1 GUID 0x00004b2f00004b2f
------------------------------
Invalid raw1394_get_ack(0xfc000f) = 0xfc
libiec61883 error: error reading oMPR
Invalid raw1394_get_ack(0xfc000f) = 0xfc
libiec61883 error: error reading iMPR

Node 2 GUID 0x000ce5fffe6f7451
------------------------------
oMPR n_plugs=1, data_rate=2, bcast_channel=63
oPCR[0] online=1, bcast_connection=0, n_p2p_connections=0
        channel=0, data_rate=2, overhead_id=0, payload=376
iMPR n_plugs=0, data_rate=2

jim


--J2SCkAp4GZ/dPZZf
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="errors.diff"

Index: errors.c
===================================================================
--- errors.c	(revision 154)
+++ errors.c	(working copy)
@@ -10,6 +10,7 @@
 
 #include <config.h>
 #include <errno.h>
+#include <stdio.h>
 
 #include "raw1394.h"
 #include "kernel-raw1394.h"
@@ -24,6 +25,7 @@
 
 int raw1394_errcode_to_errno(raw1394_errcode_t errcode)
 {
+	int error;
         static const int ack2errno[16] = {
                 0xdead,    /* invalid ack code */
                 0,         /* ack_complete */
@@ -63,10 +65,23 @@
 
         if (!raw1394_internal_err(errcode)) {
                 if (raw1394_get_ack(errcode) == 0x10
-                    || raw1394_get_ack(errcode) == L1394_ACK_PENDING)
-                        return rcode2errno[raw1394_get_rcode(errcode)];
-                else
-                        return ack2errno[raw1394_get_ack(errcode)];
+                    || raw1394_get_ack(errcode) == L1394_ACK_PENDING) {
+			error = raw1394_get_rcode(errcode);
+			if(error > 15) {
+				fprintf(stderr,"Invalid raw1394_get_rcode(0x%x) = 0x%x\n",errcode,error);
+				return error;
+			} else {
+                        	return rcode2errno[raw1394_get_rcode(errcode)];
+			}
+		} else {
+			error = raw1394_get_ack(errcode);
+			if(error > 15) {
+				fprintf(stderr,"Invalid raw1394_get_ack(0x%x) = 0x%x\n",errcode,error);
+				return error;
+			} else {
+	                        return ack2errno[raw1394_get_ack(errcode)];
+			}
+		}
         }
 
         switch (raw1394_get_internal(errcode)) {

--J2SCkAp4GZ/dPZZf--



