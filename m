From: Jody McIntyre <linux1394@modernduck.com>
Subject: [PATCH 5/6] nosy dump: hex data dump fixes
Message-ID: <20040914172213.GR25801@conscoop.ottawa.on.ca>
References: <20040914160900.GM25801@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20040914160900.GM25801@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 14 10:23:26 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Fixed data=[ display for packets where length%4 != 0.  This may still be
broken on big endian machines.

Also added -x, which dumps each packet in hex.  -x matches tcpdump.

Signed-off-by: Jody McIntyre <linux1394@modernduck.com>

Index: nosy.quilt/dump.c
===================================================================
--- nosy.quilt.orig/dump.c	2004-09-13 17:28:58.386924752 -0400
+++ nosy.quilt/dump.c	2004-09-13 17:54:36.092158024 -0400
@@ -39,6 +39,7 @@ static char *option_nosy_device = "/dev/
 static int option_transaction = 0;
 static int option_quick = 0;
 static int option_no_timestamp = 0;
+static int option_hex = 0;
 
 #define SPEED_100                0x0
 #define SPEED_200                0x1
@@ -78,6 +79,14 @@ static const struct poptOption options[]
     descrip:	"Don't print a timestamp on each dump line.",
     argDescrip:	"NO_TIMESTAMP"
   },
+  { 
+    longName:	"hex",
+    shortName:	'x',
+    argInfo:	POPT_ARG_NONE,
+    arg:	&option_hex,
+    descrip:	"Print each packet in hex.",
+    argDescrip:	"HEX"
+  },
   POPT_AUTOHELP
   POPT_TABLEEND
 };
@@ -225,7 +234,7 @@ struct link_packet {
 
       unsigned long crc; 
 
-      unsigned long data[0];
+      unsigned char data[0];
 
       /* crc and ack follows. */
 
@@ -265,7 +274,7 @@ struct link_packet {
       unsigned int data_length : 16;
  
       unsigned long crc; 
-      unsigned long data[0];
+      unsigned char data[0];
 
       /* crc and ack follows. */
 
@@ -598,6 +607,17 @@ static const char *rcode_names[] = {
 };
 
 static void
+dump_data(unsigned char *data, int length)
+{
+  int i;
+  
+  for (i = 0; i < length; i++) {
+    int skip = (i/4 == length/4) ? 4 - length%4 : 0;
+    printf("%s%02hhx", (i%4 == 0 && i != 0) ? " " : "", *(data+i+skip));
+  }
+}
+
+static void
 print_packet(unsigned long *data, size_t length)
 {
   int i;
@@ -714,35 +734,31 @@ print_packet(unsigned long *data, size_t
 
     case TCODE_READ_BLOCK_RESPONSE:
       if (!option_quick) {
-        printf("rcode=%s, data_length=%d, crc=%08lx, data=", 
+        printf("rcode=%s, data_length=%d, crc=%08lx, data=[", 
 	       rcode_names[packet->read_block_response.rcode],
 	       packet->read_block_response.data_length,
 	       packet->read_block_response.crc);
       }
       else {
-        printf("rcode=%s, data_length=%d, data=", 
+        printf("rcode=%s, data_length=%d, data=[", 
 	       rcode_names[packet->read_block_response.rcode],
 	       packet->read_block_response.data_length);
       }
-      for (i = 0; i < packet->read_block_response.data_length / 4; i++)
-	printf("%s%08lx", 
-	       (i == 0 ? "[" : " "), packet->read_block_response.data[i]);
+      dump_data(packet->write_block.data, packet->write_block.data_length);
       printf("]");
       break;
 
     case TCODE_WRITE_BLOCK:
       if (!option_quick) {
-        printf("offs=%012llx, data_length=%d, crc=%08lx, data=", 
+        printf("offs=%012llx, data_length=%d, crc=%08lx, data=[", 
 	       offs, packet->write_block.data_length,
 	       packet->write_block.crc);
       }
       else {
-        printf("offs=%012llx, data_length=%d, data=", 
+        printf("offs=%012llx, data_length=%d, data=[", 
 	       offs, packet->write_block.data_length);
       }
-      for (i = 0; i < packet->write_block.data_length / 4; i++)
-	printf("%s%08lx", 
-	       (i == 0 ? "[" : " "), packet->write_block.data[i]);
+      dump_data(packet->write_block.data, packet->write_block.data_length);
       printf("]");
       break;
 
@@ -768,6 +784,12 @@ print_packet(unsigned long *data, size_t
 	     ack_names[data[length / 4 - 1]]);
     }
 
+    if (option_hex) {
+      printf(" [");
+      dump_data((unsigned char *)data, length);
+      printf("]");
+    }
+
     printf("\n");
   }
 }



