From: Jody McIntyre <linux1394@modernduck.com>
Subject: [PATCH 3/4] nosy dump: enhancements to packet views
Message-ID: <20040924192114.GQ4273@conscoop.ottawa.on.ca>
References: <20040914160900.GM25801@conscoop.ottawa.on.ca> <41473128.4030305@bitplanet.net> <20040914180906.GU25801@conscoop.ottawa.on.ca> <414750DA.7010505@bitplanet.net> <20040924191634.GN4273@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20040924191634.GN4273@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep 24 12:22:38 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian H??gsberg <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Adds the -q option: print quick (quiet) output for each packet

-q matches tcpdump's options.

Note: I changed the order of the fields both -q and non -q mode.  I don't
see a clean way of reordering the fields only in one mode.  Options include
different sets of struct packet_field for each mode, or possibly producing
a quick mode set dynamically based on a sort order in struct packet_field.

Also, unlike last time, I left -v in since it does 3 things in v0.2.

Signed-off-by: Jody McIntyre <linux1394@modernduck.com>


Index: nosy.svn/dump.c
===================================================================
--- nosy.svn.orig/dump.c	2004-09-23 14:30:32.000000000 -0400
+++ nosy.svn/dump.c	2004-09-24 11:46:58.664316152 -0400
@@ -1,3 +1,5 @@
+/* -*- Mode: C; c-basic-offset: 2; indent-tabs-mode: nil -*- */
+
 #include <stdlib.h>
 #include <stdio.h>
 #include <string.h>
@@ -20,6 +22,7 @@ print_packet(unsigned long *data, size_t
 
 static char *option_nosy_device = "/dev/nosy";
 static char *option_view = "packet";
+static int option_quick = 0;
 
 #define SPEED_100                0x0
 #define SPEED_200                0x1
@@ -48,6 +51,15 @@ static const struct poptOption options[]
     descrip:	"Specify view of bus traffic: packet, transaction or stats.",
     argDescrip:	"VIEW"
   },
+  {
+    longName:  "quick",
+    shortName: 'q',
+    argInfo:   POPT_ARG_NONE,
+    arg:       &option_quick,
+    descrip:   "Quick (quiet?) output.  Print less, shorter packet "
+                "information.",
+    argDescrip:        "QUICK"
+  },
   POPT_AUTOHELP
   POPT_TABLEEND
 };
@@ -388,6 +400,21 @@ static const char * const tcode_names[] 
   "lock_response"
 };
 
+static const char * const q_tcode_names[] = {
+  "WQ ",
+  "WB ",
+  "WR ",
+  "RES",
+  "RQ ",
+  "RB ",
+  "RQR",
+  "RBR",
+  "CS ",
+  "LRQ",
+  "ISO",
+  "LRS"
+};
+
 static const char * const ack_names[] = {
   "no ack",
   "ack_complete",
@@ -434,89 +461,101 @@ enum {
 
 struct packet_info {
   const char *name;
+  const char *short_name;
   int type;
   int response_tcode;
   struct packet_field *fields;
   int field_count;
 };
 
+enum {
+  QUICK_SHOW,
+  QUICK_VALUEONLY,
+  QUICK_HIDE,
+  QUICK_AND3F
+};
+
 struct packet_field {
   const char *name;	/* Short name for field. */
-  int offset, width;	/* Location of field, specified in bits. */
+  int offset, width;   /* Location of field, specified in bits. */
+  int quick_action;	/* What to do in quick mode */
+  const char *quick_format;	/* printf format */
   const char * const *value_names;
+  const char * const *quick_names;
 };
 
-#define COMMON_REQUEST_FIELDS			\
-  { "dest", 0, 16 },				\
-  { "tl", 16, 6 },				\
-  { "rt", 22, 2, retry_names },			\
-  { "tcode", 24, 4, tcode_names },		\
-  { "pri", 28, 4 },				\
-  { "src", 32, 16 },				\
-  { "offs", 48, 48 }
-
-#define COMMON_RESPONSE_FIELDS			\
-  { "dest", 0, 16 },				\
-  { "tl", 16, 6 },				\
-  { "rt", 22, 2 },				\
-  { "tcode", 24, 4, tcode_names },		\
-  { "pri", 28, 4 },				\
-  { "src", 32, 16 },				\
-  { "rcode", 48, 4, rcode_names }		\
+#define COMMON_REQUEST_FIELDS						\
+  { "tcode", 24, 4, QUICK_VALUEONLY, "%s ", tcode_names, q_tcode_names },\
+  { "tl", 16, 6, QUICK_VALUEONLY, "%02x " },				\
+  { "rt", 22, 2, QUICK_HIDE, NULL, retry_names },			\
+  { "src", 32, 16, QUICK_AND3F, "%02x > " },				\
+  { "dest", 0, 16, QUICK_AND3F, "%02x " },				\
+  { "pri", 28, 4, QUICK_HIDE, NULL },					\
+  { "offs", 48, 48, QUICK_SHOW, "%s=%012x " }
+
+#define COMMON_RESPONSE_FIELDS						\
+  { "tcode", 24, 4, QUICK_VALUEONLY, "%s ", tcode_names, q_tcode_names },\
+  { "tl", 16, 6, QUICK_VALUEONLY, "%02x " },				\
+  { "rt", 22, 2, QUICK_HIDE, NULL },					\
+  { "src", 32, 16, QUICK_AND3F, "%02x > " },				\
+  { "dest", 0, 16, QUICK_AND3F, "%02x " },				\
+  { "pri", 28, 4, QUICK_HIDE, NULL },					\
+  { "rcode", 48, 4, QUICK_SHOW, "%s ", rcode_names, rcode_names }
 
 struct packet_field read_quadlet_request_fields[] = {
   COMMON_REQUEST_FIELDS,
-  { "crc", 96, 32 },
-  { "ack", 156, 4, ack_names }
+  { "crc", 96, 32, QUICK_HIDE, NULL },
+  { "ack", 156, 4, QUICK_VALUEONLY, NULL, ack_names, ack_names }
 };
 
 struct packet_field read_quadlet_response_fields[] = {
   COMMON_RESPONSE_FIELDS,
-  { "data", 96, 32 },
-  { "crc", 128, 32 },
-  { "ack", 188, 4, ack_names }
+  { "data", 96, 32, QUICK_SHOW, "%s=%08x " },
+  { "crc", 128, 32, QUICK_HIDE, NULL },
+  { "ack", 188, 4, QUICK_VALUEONLY, NULL, ack_names, ack_names }
 };
 
 struct packet_field read_block_request_fields[] = {
   COMMON_REQUEST_FIELDS,
-  { "data_length", 96, 16 },
-  { "extended_tcode", 112, 16 },
-  { "crc", 128, 32 },
-  { "ack", 188, 4 },
+  { "data_length", 96, 16, QUICK_SHOW, "%s=%d " },
+  { "extended_tcode", 112, 16, QUICK_HIDE, NULL },
+  { "crc", 128, 32, QUICK_HIDE, NULL },
+  { "ack", 188, 4, QUICK_VALUEONLY, "%s ", ack_names, ack_names },
 };
 
 struct packet_field read_block_response_fields[] = {
   COMMON_RESPONSE_FIELDS,
-  { "data_length", 96, 16 },
-  { "extended_tcode", 96, 16 }
+  { "data_length", 96, 16, QUICK_HIDE, NULL },
+  { "extended_tcode", 96, 16, QUICK_HIDE, NULL },
   /* FIXME: How to describe payload... */
 };
 
 struct packet_field write_quadlet_request_fields[] = {
   COMMON_REQUEST_FIELDS,
-  { "data", 96, 32 }
+  { "data", 96, 32, QUICK_SHOW, "%s=%08x" }
 };
 
 struct packet_field write_block_request_fields[] = {
   COMMON_REQUEST_FIELDS,
-  { "data_length", 96, 16 },
-  { "extended_tcode", 96, 16 }
+  { "data_length", 96, 16, QUICK_HIDE, NULL },
+  { "extended_tcode", 112, 16, QUICK_HIDE, NULL },
   /* FIXME: How to describe payload... */
 };
 
 struct packet_field write_response_fields[] = {
   COMMON_RESPONSE_FIELDS,
-  { "reserved", 64, 32 }
+  { "reserved", 64, 32, QUICK_HIDE, NULL }
 };
 
 struct packet_field cycle_start_fields[] = {
-  { "tcode", 24, 4, tcode_names },
+  { "tcode", 24, 4, QUICK_HIDE, NULL, tcode_names },
 };
 
 
 static struct packet_info packet_info[] = {
   {
     .name =		"write_quadlet_request",
+    .short_name =	"WQ ",
     .type =		PACKET_REQUEST,
     .response_tcode =	TCODE_WRITE_RESPONSE,
     .fields =		write_quadlet_request_fields,
@@ -524,6 +563,7 @@ static struct packet_info packet_info[] 
   },
   {
     .name =		"write_block_request",
+    .short_name =	"WB ",
     .type =		PACKET_REQUEST,
     .response_tcode = 	TCODE_WRITE_RESPONSE,
     .fields =		write_block_request_fields,
@@ -531,16 +571,19 @@ static struct packet_info packet_info[] 
   },
   {
     .name =		"write_response",
+    .short_name =	"WR ",
     .type =		PACKET_RESPONSE,
     .fields =		write_response_fields,
     .field_count =	array_length(write_response_fields)
   },
   {
     .name =		"reserved",
+    .short_name =	"RES",
     .type =		PACKET_RESERVED,
   },
   {
     .name =		"read_quadlet_request",
+    .short_name =	"RQ ",
     .type =		PACKET_REQUEST,
     .response_tcode = 	TCODE_READ_QUADLET_RESPONSE,
     .fields =		read_quadlet_request_fields,
@@ -548,6 +591,7 @@ static struct packet_info packet_info[] 
   },
   {
     .name =		"read_block_request",
+    .short_name =	"RB ",
     .type =		PACKET_REQUEST,
     .response_tcode = 	TCODE_READ_BLOCK_RESPONSE,
     .fields =		read_block_request_fields,
@@ -555,32 +599,38 @@ static struct packet_info packet_info[] 
   },
   {
     .name =		"read_quadlet_response",
+    .short_name =	"RQR",
     .type =		PACKET_RESPONSE,
     .fields =		read_quadlet_response_fields,
     .field_count =	array_length(read_quadlet_response_fields)
   },
   {
     .name =		"read_block_response",
+    .short_name =	"RBR",
     .type =		PACKET_RESPONSE,
     .fields =		read_block_response_fields,
     .field_count =	array_length(read_block_response_fields)
   },
   {
     .name =		"cycle_start",
+    .short_name =	"CS ",
     .type =		PACKET_OTHER,
     .fields =		cycle_start_fields,
     .field_count =	array_length(cycle_start_fields)
   },
   {
     .name =		"lock_request",
+    .short_name =	"LRQ",
     .type =		PACKET_REQUEST,
   },
   {
     .name =		"iso_data",
+    .short_name =	"ISO",
     .type =		PACKET_OTHER
   },
   {
     .name =		"lock_response",
+    .short_name =	"LRS",
     .type =		PACKET_RESPONSE
   }
 };
@@ -733,17 +783,22 @@ void decode_link_packet(struct link_pack
   struct packet_info *pi;
   int i;
 
-
   pi = &packet_info[packet->common.tcode];
   
   for (i = 0; i < pi->field_count; i++) {
     struct packet_field *f = &pi->fields[i];
 
+    if (option_quick && f->quick_action == QUICK_HIDE)
+      continue;
+
     if (f->value_names != NULL) {
       unsigned long bits;
 
       bits = get_bits(packet, f->offset, f->width);
-      printf("%s", f->value_names[bits]);
+      if (!option_quick)
+	  printf("%s", f->value_names[bits]);
+      else
+	  printf(f->quick_format, f->quick_names[bits]);
     }
     else if (f->width > 32) {
       unsigned long long bits;
@@ -756,16 +811,36 @@ void decode_link_packet(struct link_pack
       bits = (bits << low_width) | 
 	get_bits(packet, f->offset + high_width, low_width);
 
-      printf("%s=0x%llx", f->name, bits);
+      if (option_quick) {
+	if (f->quick_action == QUICK_VALUEONLY)
+	  printf(f->quick_format, bits);
+	else
+	  printf(f->quick_format, f->name, bits);
+      }
+      else
+	printf("%s=0x%llx", f->name, bits);
     }
     else {
       unsigned int bits;
 
       bits = get_bits(packet, f->offset, f->width);
-      printf("%s=0x%x", f->name, bits);
+
+      if (option_quick) {
+	if (f->quick_action == QUICK_AND3F) {
+	  bits = bits & 0x3f;
+	  printf(f->quick_format, bits);
+	}
+	else if (f->quick_action == QUICK_VALUEONLY)
+	  printf(f->quick_format, bits);
+	else {
+	  printf(f->quick_format, f->name, bits);
+	}
+      }
+      else
+	printf("%s=0x%x", f->name, bits);
     }
 
-    if (i < pi->field_count - 1)
+    if (!option_quick && i < pi->field_count - 1)
       printf(", ");
   }
   printf("\n");
@@ -822,14 +897,25 @@ print_packet(unsigned long *data, size_t
 	static const char * const speed_names[] = {
 	  "S100", "S200", "S400", "BETA"
 	};
-	printf("self id: phy_id=%02x, link %s, gap_count=%d, speed=%s%s%s\n", 
-	       pp->self_id.phy_id,
-	       (pp->self_id.link_active ? "active" : "not active"),
-	       pp->self_id.gap_count,
-	       speed_names[pp->self_id.phy_speed],
-	       (pp->self_id.contender ? ", irm contender" : ""),
-	       (pp->self_id.initiated_reset ? ", initiator" : ""));
-	       
+
+	if (!option_quick) {
+	  printf("self id: phy_id=%02x, link %s, gap_count=%d, speed=%s%s%s\n", 
+		 pp->self_id.phy_id,
+		 (pp->self_id.link_active ? "active" : "not active"),
+		 pp->self_id.gap_count,
+		 speed_names[pp->self_id.phy_speed],
+		 (pp->self_id.contender ? ", irm contender" : ""),
+		 (pp->self_id.initiated_reset ? ", initiator" : ""));
+	}
+	else {
+	  printf("ID     %02x      %s, gap_count=%d, speed=%s%s%s\n", 
+		 pp->self_id.phy_id,
+		 (pp->self_id.link_active ? "active" : "not active"),
+		 pp->self_id.gap_count,
+		 speed_names[pp->self_id.phy_speed],
+		 (pp->self_id.contender ? ", irm contender" : ""),
+		 (pp->self_id.initiated_reset ? ", initiator" : ""));
+	}
       }
       break;
     default:
@@ -842,7 +928,6 @@ print_packet(unsigned long *data, size_t
   }
   else {
     struct link_packet *packet = (struct link_packet *) data;
-
     decode_link_packet(packet);
   }
 }



