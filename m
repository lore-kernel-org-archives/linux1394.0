From: Jody McIntyre <linux1394@modernduck.com>
Subject: [PATCH 4/6] nosy dump: enhancements to packet views
Message-ID: <20040914172136.GQ25801@conscoop.ottawa.on.ca>
References: <20040914160900.GM25801@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20040914160900.GM25801@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 14 10:22:09 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Added timestamp to each output line, on by default.

Changes the -v (view) option to:
-n: transactioN view, equivalent to -v transaction
-q: print quick (quiet) output for each packet
-t: don't print timestamp

-q and -t match tcpdump.  -n in tcpdump means "don't convert addresses",
which doesn't make sense for 1394.

Signed-off-by: Jody McIntyre <linux1394@modernduck.com>

Index: nosy.quilt/dump.c
===================================================================
--- nosy.quilt.orig/dump.c	2004-09-13 15:31:55.228607104 -0400
+++ nosy.quilt/dump.c	2004-09-13 17:23:15.177100576 -0400
@@ -26,6 +26,8 @@
 #include <asm/byteorder.h>
 #include <popt.h>
 #include <byteswap.h>
+#include <sys/time.h>
+#include <time.h>
 
 #include "nosy-user.h"
 #include "list.h"
@@ -34,7 +36,9 @@ static void
 print_packet(unsigned long *data, size_t length);
 
 static char *option_nosy_device = "/dev/nosy";
-static char *option_view = "packet";
+static int option_transaction = 0;
+static int option_quick = 0;
+static int option_no_timestamp = 0;
 
 #define SPEED_100                0x0
 #define SPEED_200                0x1
@@ -50,12 +54,29 @@ static const struct poptOption options[]
     argDescrip:	"DEVICE"
   },
   { 
-    longName:	"view",
-    shortName:	'v',
-    argInfo:	POPT_ARG_STRING,
-    arg:	&option_view,
-    descrip:	"Specify view of bus traffic: packet or transaction.",
-    argDescrip:	"VIEW"
+    longName:	"transaction",
+    shortName:	'n',
+    argInfo:	POPT_ARG_NONE,
+    arg:	&option_transaction,
+    descrip:	"Group bus traffic by transactioN.",
+    argDescrip:	"TRANSACTION"
+  },
+  { 
+    longName:	"quick",
+    shortName:	'q',
+    argInfo:	POPT_ARG_NONE,
+    arg:	&option_quick,
+    descrip:	"Quick (quiet?) output.  Print less, shorter packet "
+                "information.",
+    argDescrip:	"QUICK"
+  },
+  { 
+    longName:	"timestamp",
+    shortName:	't',
+    argInfo:	POPT_ARG_NONE,
+    arg:	&option_no_timestamp,
+    descrip:	"Don't print a timestamp on each dump line.",
+    argDescrip:	"NO_TIMESTAMP"
   },
   POPT_AUTOHELP
   POPT_TABLEEND
@@ -387,6 +408,7 @@ enum {
 
 struct packet_info {
   const char *name;
+  const char *short_name;
   int type;
   int response_tcode;
   unsigned int unified_allowed;
@@ -397,22 +419,21 @@ struct packet_info {
   unsigned int lock : 1;
   unsigned int request : 1;
   unsigned int response : 1;
-  
 };
 
 static struct packet_info packet_info[] = {
-  { "write_quadlet",         PACKET_REQUEST,  TCODE_WRITE_RESPONSE },
-  { "write_block",           PACKET_REQUEST,  TCODE_WRITE_RESPONSE },
-  { "write_response",        PACKET_RESPONSE, -1 },
-  { "reserved",              PACKET_RESERVED, -1 },
-  { "read_quadlet",          PACKET_REQUEST,  TCODE_READ_QUADLET_RESPONSE },
-  { "read_block",            PACKET_REQUEST,  TCODE_READ_BLOCK_RESPONSE },
-  { "read_quadlet_response", PACKET_RESPONSE, -1 },
-  { "read_block_response",   PACKET_RESPONSE, -1 },
-  { "cycle_start",           PACKET_OTHER,    -1 },
-  { "lock_request",          PACKET_REQUEST,  TCODE_LOCK_RESPONSE },
-  { "iso_data",              PACKET_OTHER,    -1 },
-  { "lock_response",         PACKET_RESPONSE, -1 }
+  { "write_quadlet",         "WQ ", PACKET_REQUEST,  TCODE_WRITE_RESPONSE },
+  { "write_block",           "WB ", PACKET_REQUEST,  TCODE_WRITE_RESPONSE },
+  { "write_response",        "WR ", PACKET_RESPONSE, -1 },
+  { "reserved",              "RES", PACKET_RESERVED, -1 },
+  { "read_quadlet",          "RQ ", PACKET_REQUEST,  TCODE_READ_QUADLET_RESPONSE },
+  { "read_block",            "RB ", PACKET_REQUEST,  TCODE_READ_BLOCK_RESPONSE },
+  { "read_quadlet_response", "RQR", PACKET_RESPONSE, -1 },
+  { "read_block_response",   "RBR", PACKET_RESPONSE, -1 },
+  { "cycle_start",           "CS ", PACKET_OTHER,    -1 },
+  { "lock_request",          "LRQ", PACKET_REQUEST,  TCODE_LOCK_RESPONSE },
+  { "iso_data",              "ISO", PACKET_OTHER,    -1 },
+  { "lock_response",         "LRS", PACKET_RESPONSE, -1 }
 };
 
 void
@@ -580,6 +601,12 @@ static void
 print_packet(unsigned long *data, size_t length)
 {
   int i;
+  struct timeval tv;
+
+  if (!option_no_timestamp) {
+    gettimeofday(&tv, NULL);
+    printf("%d: ", (int)tv.tv_sec);
+  }
 
   if (length == 0)
     printf("bus reset\n");
@@ -622,13 +649,22 @@ print_packet(unsigned long *data, size_t
 	       pp->ext_self_id.phy_id, pp->ext_self_id.sequence);
       }
       else {
-	printf("self id: phy_id=%02x, link %s, gap_count=%d, speed=S%d%s\n", 
-	       pp->self_id.phy_id,
-	       (pp->self_id.link_active ? "active" : "not active"),
-	       pp->self_id.gap_count,
-	       (1 << pp->self_id.phy_speed) * 100,
-	       (pp->self_id.contender ? ", irm contender" : ""));
-	       
+	if (!option_quick) {
+	  printf("self id: phy_id=%02x, link %s, gap_count=%d, speed=S%d%s\n", 
+		 pp->self_id.phy_id,
+		 (pp->self_id.link_active ? "active" : "not active"),
+		 pp->self_id.gap_count,
+		 (1 << pp->self_id.phy_speed) * 100,
+		 (pp->self_id.contender ? ", irm contender" : ""));
+	}
+	else {
+	  printf("ID :    %04x        %s, gap_count=%d, speed=S%d%s\n", 
+		 pp->self_id.phy_id,
+		 (pp->self_id.link_active ? "link" : "down"),
+		 pp->self_id.gap_count,
+		 (1 << pp->self_id.phy_speed) * 100,
+		 (pp->self_id.contender ? ", irm contender" : ""));
+	}
       }
       break;
     }
@@ -636,16 +672,26 @@ print_packet(unsigned long *data, size_t
   else {
     struct link_packet *packet = (struct link_packet *) data;
     unsigned long long offs;
-    unsigned long crc;
 
     /* It's a link packet. Link packets are also 1 quadlet
      * longer than usual because of the ack code. */
 
-    printf("%s: dest=%04x, tl=%02x, src=%04x, ",
-	   packet_info[packet->common.tcode].name,
-	   packet->common.destination, 
-	   packet->common.tlabel,
-	   packet->common.source);
+    if (!option_quick) {
+      printf("%s: dest=%04x, tl=%02x, src=%04x, ",
+	     packet_info[packet->common.tcode].name,
+	     packet->common.destination, 
+	     packet->common.tlabel,
+	     packet->common.source);
+    }
+    else {
+      int d_node = packet->common.destination & 0x3f;
+      int s_node = packet->common.source & 0x3f;
+
+      printf("%s: %02x %04x > %04x ",
+	     packet_info[packet->common.tcode].short_name,
+	     packet->common.tlabel,
+	     s_node, d_node);
+    }
 
     offs = ((long long) packet->common.offset_high << 32) | 
       packet->common.offset_low;
@@ -667,10 +713,17 @@ print_packet(unsigned long *data, size_t
       break;
 
     case TCODE_READ_BLOCK_RESPONSE:
-      printf("rcode=%s, data_length=%d, crc=%08lx, data=", 
-	     rcode_names[packet->read_block_response.rcode],
-	     packet->read_block_response.data_length,
-	     packet->read_block_response.crc);
+      if (!option_quick) {
+        printf("rcode=%s, data_length=%d, crc=%08lx, data=", 
+	       rcode_names[packet->read_block_response.rcode],
+	       packet->read_block_response.data_length,
+	       packet->read_block_response.crc);
+      }
+      else {
+        printf("rcode=%s, data_length=%d, data=", 
+	       rcode_names[packet->read_block_response.rcode],
+	       packet->read_block_response.data_length);
+      }
       for (i = 0; i < packet->read_block_response.data_length / 4; i++)
 	printf("%s%08lx", 
 	       (i == 0 ? "[" : " "), packet->read_block_response.data[i]);
@@ -678,9 +731,15 @@ print_packet(unsigned long *data, size_t
       break;
 
     case TCODE_WRITE_BLOCK:
-      printf("offs=%012llx, data_length=%d, crc=%08lx, data=", 
-	     offs, packet->write_block.data_length,
-	     packet->write_block.crc);
+      if (!option_quick) {
+        printf("offs=%012llx, data_length=%d, crc=%08lx, data=", 
+	       offs, packet->write_block.data_length,
+	       packet->write_block.crc);
+      }
+      else {
+        printf("offs=%012llx, data_length=%d, data=", 
+	       offs, packet->write_block.data_length);
+      }
       for (i = 0; i < packet->write_block.data_length / 4; i++)
 	printf("%s%08lx", 
 	       (i == 0 ? "[" : " "), packet->write_block.data[i]);
@@ -700,9 +759,16 @@ print_packet(unsigned long *data, size_t
       printf(" [packet specific fields]");
     }
 
-    /* Print crc and ack */
-    printf(" crc=%08lx, %s\n",
-	   data[length / 4 - 2], ack_names[data[length / 4 - 1]]);
+    if (!option_quick) {
+      printf(" crc=%08lx, %s",
+	     data[length / 4 - 2], ack_names[data[length / 4 - 1]]);
+    }
+    else {
+      printf(" %s",
+	     ack_names[data[length / 4 - 1]]);
+    }
+
+    printf("\n");
   }
 }
 
@@ -713,7 +779,6 @@ int main(int argc, const char *argv[])
 
   poptContext con;
   int retval;
-  int transaction_view;
 
   con = poptGetContext(NULL, argc, argv, options, 0);
   retval = poptGetNextOpt(con);
@@ -728,8 +793,6 @@ int main(int argc, const char *argv[])
     exit(-1);
   }
 
-  transaction_view = (strcmp(option_view, "transaction") == 0);
-
   if (1) {
     unsigned long buf[1024];
     int length;
@@ -741,7 +804,7 @@ int main(int argc, const char *argv[])
     while (1) {
       length = read(fd, buf, sizeof buf);
 
-      if (transaction_view)
+      if (option_transaction)
 	handle_packet(buf, length);
       else
 	print_packet(buf, length);



