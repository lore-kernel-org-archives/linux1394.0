Message-ID: <3F746E9D.1000303@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Cleanup: remove data_be
Content-Type: multipart/mixed;
 boundary="------------070206030604010407010805"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep 26 09:53:10 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Ben Collins <bcollins@debian.org>

This is a multi-part message in MIME format.
--------------070206030604010407010805
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Hi Ben,

The following patch removes the data_be field from struct hpsb_packet. 
It isn't used by either highlevel or lowlevel drivers, in fact 
everywhere it's implicitly assumed that the payload is big-endian.  As 
it is, it's just a source of confusion.

Kristian

--------------070206030604010407010805
Content-Type: text/plain;
 name="remove-data-be"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="remove-data-be"

Index: ieee1394_core.c
===================================================================
--- ieee1394_core.c	(revision 1064)
+++ ieee1394_core.c	(working copy)
@@ -157,7 +157,6 @@
 	packet->complete_data = NULL;
         packet->state = hpsb_unused;
         packet->generation = -1;
-        packet->data_be = 1;
 
         return packet;
 }
@@ -538,17 +537,7 @@
                 memcpy(data, packet->header, packet->header_size);
 
                 if (packet->data_size)
-                {
-                        if (packet->data_be) {
-                                memcpy(((u8*)data)+packet->header_size, packet->data, packet->data_size);
-                        } else {
-                                int i;
-                                quadlet_t *my_data=(quadlet_t*) ((u8*) data + packet->data_size);
-                                for (i=0; i < packet->data_size/4; i++) {
-                                        my_data[i] = cpu_to_be32(packet->data[i]);
-                                }
-                        }
-                }
+			memcpy(((u8*)data)+packet->header_size, packet->data, packet->data_size);
 
                 dump_packet("send packet local:", packet->header,
                             packet->header_size);
Index: ieee1394_core.h
===================================================================
--- ieee1394_core.h	(revision 1064)
+++ ieee1394_core.h	(working copy)
@@ -40,11 +40,6 @@
         unsigned expect_response:1;
         unsigned no_waiter:1;
 
-        /* Data big endianness flag - may vary from request to request.  The
-         * header is always in machine byte order.
-         * Not really used currently.  */
-        unsigned data_be:1;
-
         /* Speed to transmit with: 0 = 100Mbps, 1 = 200Mbps, 2 = 400Mbps */
         unsigned speed_code:2;
 
Index: pcilynx.c
===================================================================
--- pcilynx.c	(revision 1064)
+++ pcilynx.c	(working copy)
@@ -521,10 +521,6 @@
                 break;
         }                
 
-        if (!packet->data_be) {
-                pcl.buffer[1].control |= PCL_BIGENDIAN;
-        }
-
         put_pcl(lynx, d->pcl, &pcl);
         run_pcl(lynx, d->pcl_start, d->channel);
 }

--------------070206030604010407010805--




