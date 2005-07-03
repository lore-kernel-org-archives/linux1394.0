Message-Id: <200507032147.j63LlbvK017181@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
Subject: [PATCH] ieee1394-core.h: make ack_code and tcode explicitly signed
In-Reply-To: <1114653512.7111.216.camel@gaston>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jul  3 14:49:43 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: benh@kernel.crashing.org

Platforms differ WRT hpsb_packet.ack_code and hpsb_packet.tcode being
signed char or unsigned char.

This leads to different behaviour when ack_code is cast to int in
hpsb_packet_success(). All ACKX_* codes may be mistaken for invalid ack,
although this only adds a spurious warning.

There does not seem to be a problem with tcode, but better be safe and
use the same datatype on all platforms.

Spotted by Paul Mackerras (?) and Benjamin Herrenschmidt,
http://marc.theaimsgroup.com/?l=linux1394-devel&m=111465364509329
ACKX_* mismatch seen in a report by Sjoerd Simons,
http://marc.theaimsgroup.com/?l=linux1394-user&m=111692728832395

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>


Index: ieee1394_core.h
===================================================================
--- ieee1394_core.h	(revision 1294)
+++ ieee1394_core.h	(working copy)
@@ -38,8 +38,8 @@
 
         /* These are core internal. */
         signed char tlabel;
-        char ack_code;
-        char tcode;
+        signed char ack_code;
+        signed char tcode;
 
         unsigned expect_response:1;
         unsigned no_waiter:1;




