Message-Id: <200402032252.i13MqFI4018280@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: 1394a acknowledge codes
MIME-Version: 1.0
Content-Type: MULTIPART/mixed; BOUNDARY="-1463798016-1804289383-1075848897=:19997"
Content-Transfer-Encoding: BINARY
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  3 14:53:09 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

---1463798016-1804289383-1075848897=:19997
Content-Type: TEXT/plain; charset=us-ascii

ieee1394.h only offers 1394-1995 ack codes. The three codes
added by 1394a are missing. hpsb_packet_success() reports such
codes misleadingly as invalid codes.

#define ACK_TARDY           0xb
/* target is in power conservation mode, packet was not accepted,
   may be retried after a reasonable pause */

#define ACK_CONFLICT_ERROR  0xc
/* packet not accepted due to resource conflict --- now that is
   what I call a stylish excuse */

#define ACK_ADDRESS_ERROR   0xf
/* packet not accepted, destination_offset is inaccessible */

I am not sure which return codes should follow these acks in
hpsb_packet_success(). Correct my guess as you see fit.
-- 
Stefan Richter
-=====-=-=-- --=- ---==
http://arcgraph.de/sr/

---1463798016-1804289383-1075848897=:19997
Content-Type: TEXT/plain; name="1394a_ack_codes.diff"
Content-Disposition: attachment; filename="1394a_ack_codes.diff"

Index: trunk/ieee1394_transactions.c
===================================================================
--- trunk/ieee1394_transactions.c	(revision 1119)
+++ trunk/ieee1394_transactions.c	(working copy)
@@ -239,6 +239,16 @@
                         return -EAGAIN;
                 }
 
+        case ACK_TARDY:
+                /* FIXME: retry after grace period? */
+                HPSB_WARN("got ack_tardy from node %d, cannot handle",
+                          packet->node_id);
+                return -EREMOTEIO;
+
+        case ACK_ADDRESS_ERROR:
+                return -EINVAL;
+
+        case ACK_CONFLICT_ERROR: /* FIXME: Are we meant to retry? */
         case ACKX_NONE:
         case ACKX_SEND_ERROR:
         case ACKX_ABORTED:
Index: trunk/ieee1394.h
===================================================================
--- trunk/ieee1394.h	(revision 1119)
+++ trunk/ieee1394.h	(working copy)
@@ -36,8 +36,11 @@
 #define ACK_BUSY_X               0x4
 #define ACK_BUSY_A               0x5
 #define ACK_BUSY_B               0x6
+#define ACK_TARDY                0xb
+#define ACK_CONFLICT_ERROR       0xc
 #define ACK_DATA_ERROR           0xd
 #define ACK_TYPE_ERROR           0xe 
+#define ACK_ADDRESS_ERROR        0xf
 
 /* Non-standard "ACK codes" for internal use */
 #define ACKX_NONE                (-1)

---1463798016-1804289383-1075848897=:19997--



