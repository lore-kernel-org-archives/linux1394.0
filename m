From: Jody McIntyre <linux1394@modernduck.com>
Subject: [PATCH 4/4] nosy dump: hex data dump fixes
Message-ID: <20040924192214.GR4273@conscoop.ottawa.on.ca>
References: <20040914160900.GM25801@conscoop.ottawa.on.ca> <41473128.4030305@bitplanet.net> <20040914180906.GU25801@conscoop.ottawa.on.ca> <414750DA.7010505@bitplanet.net> <20040924191634.GN4273@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20040924191634.GN4273@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep 24 12:23:22 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian H??gsberg <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Added data display for variable length packets (write_block and
read_block_response), as well as crc and ack display for these.

This is untested on big endian.  A warning will be printed if needed.

Also added -x, which dumps each packet in hex.  -x matches tcpdump.

Signed-off-by: Jody McIntyre <linux1394@modernduck.com>


Index: nosy.svn/dump.c
===================================================================
--- nosy.svn.orig/dump.c	2004-09-24 11:46:58.664316152 -0400
+++ nosy.svn/dump.c	2004-09-24 14:57:34.921740760 -0400
@@ -23,6 +23,7 @@ print_packet(unsigned long *data, size_t
 static char *option_nosy_device = "/dev/nosy";
 static char *option_view = "packet";
 static int option_quick = 0;
+static int option_hex = 0;
 
 #define SPEED_100                0x0
 #define SPEED_200                0x1
@@ -60,6 +61,14 @@ static const struct poptOption options[]
                 "information.",
     argDescrip:        "QUICK"
   },
+  {
+    longName:  "hex",
+    shortName: 'x',
+    argInfo:   POPT_ARG_NONE,
+    arg:       &option_hex,
+    descrip:   "Print each packet in hex.",
+    argDescrip:        "HEX"
+  },
   POPT_AUTOHELP
   POPT_TABLEEND
 };
@@ -477,7 +486,8 @@ enum {
 
 struct packet_field {
   const char *name;	/* Short name for field. */
-  int offset, width;   /* Location of field, specified in bits. */
+  int offset;		/* Location of field in bits (- = from end) */
+  int width;		/* Width of field in bits (0 = variable) */
   int quick_action;	/* What to do in quick mode */
   const char *quick_format;	/* printf format */
   const char * const *value_names;
@@ -505,14 +515,14 @@ struct packet_field {
 struct packet_field read_quadlet_request_fields[] = {
   COMMON_REQUEST_FIELDS,
   { "crc", 96, 32, QUICK_HIDE, NULL },
-  { "ack", 156, 4, QUICK_VALUEONLY, NULL, ack_names, ack_names }
+  { "ack", 156, 4, QUICK_VALUEONLY, "%s ", ack_names, ack_names }
 };
 
 struct packet_field read_quadlet_response_fields[] = {
   COMMON_RESPONSE_FIELDS,
   { "data", 96, 32, QUICK_SHOW, "%s=%08x " },
   { "crc", 128, 32, QUICK_HIDE, NULL },
-  { "ack", 188, 4, QUICK_VALUEONLY, NULL, ack_names, ack_names }
+  { "ack", 188, 4, QUICK_VALUEONLY, "%s ", ack_names, ack_names }
 };
 
 struct packet_field read_block_request_fields[] = {
@@ -520,31 +530,40 @@ struct packet_field read_block_request_f
   { "data_length", 96, 16, QUICK_SHOW, "%s=%d " },
   { "extended_tcode", 112, 16, QUICK_HIDE, NULL },
   { "crc", 128, 32, QUICK_HIDE, NULL },
-  { "ack", 188, 4, QUICK_VALUEONLY, "%s ", ack_names, ack_names },
+  { "ack", 188, 4, QUICK_VALUEONLY, "%s ", ack_names, ack_names }
 };
 
 struct packet_field read_block_response_fields[] = {
   COMMON_RESPONSE_FIELDS,
   { "data_length", 96, 16, QUICK_HIDE, NULL },
-  { "extended_tcode", 96, 16, QUICK_HIDE, NULL },
-  /* FIXME: How to describe payload... */
+  { "extended_tcode", 112, 16, QUICK_HIDE, NULL },
+  { "crc", 128, 32, QUICK_HIDE, NULL },
+  { "data", 160, 0, QUICK_SHOW, NULL },
+  { "crc", -64, 32, QUICK_HIDE, NULL },
+  { "ack", -4, 4, QUICK_VALUEONLY, "%s ", ack_names, ack_names }
+  /* fixme and similar, should be -4,4? */
 };
 
 struct packet_field write_quadlet_request_fields[] = {
   COMMON_REQUEST_FIELDS,
-  { "data", 96, 32, QUICK_SHOW, "%s=%08x" }
+  { "data", 96, 32, QUICK_SHOW, "%s=%08x" },
+  { "ack", -4, 4, QUICK_VALUEONLY, "%s ", ack_names, ack_names }
 };
 
 struct packet_field write_block_request_fields[] = {
   COMMON_REQUEST_FIELDS,
   { "data_length", 96, 16, QUICK_HIDE, NULL },
   { "extended_tcode", 112, 16, QUICK_HIDE, NULL },
-  /* FIXME: How to describe payload... */
+  { "crc", 128, 32, QUICK_HIDE, NULL },
+  { "data", 160, 0, QUICK_SHOW, NULL },
+  { "crc", -64, 32, QUICK_HIDE, NULL },
+  { "ack", -4, 4, QUICK_VALUEONLY, "%s ", ack_names, ack_names }
 };
 
 struct packet_field write_response_fields[] = {
   COMMON_RESPONSE_FIELDS,
-  { "reserved", 64, 32, QUICK_HIDE, NULL }
+  { "reserved", 64, 32, QUICK_HIDE, NULL },
+  { "ack", -4, 4, QUICK_VALUEONLY, "%s ", ack_names, ack_names }
 };
 
 struct packet_field cycle_start_fields[] = {
@@ -778,38 +797,69 @@ unsigned int get_bits(struct link_packet
   return (data[index] >> shift) & mask;
 }
 
-void decode_link_packet(struct link_packet *packet)
+void dump_data(unsigned char *data, int length)
+{
+  int i;
+
+  for (i = 0; i < length; i++) {
+#if __BYTE_ORDER == __LITTLE_ENDIAN
+    int corr = 3 - 2*(i%4);
+#elif __BYTE_ORDER == __BIG_ENDIAN
+#define corr 0
+    static int warned = 0;
+    if (!warned++) {
+      fprintf(stderr, "warning: data dumping is untested on big endian\n");
+    }
+#endif
+    printf("%s%02hhx", (i%4 == 0 && i != 0) ? " " : "", *(data+i+corr));
+  }
+}
+
+void decode_link_packet(unsigned long *data, size_t length)
 {
   struct packet_info *pi;
   int i;
+  struct link_packet *packet = (struct link_packet *) data;
 
   pi = &packet_info[packet->common.tcode];
   
   for (i = 0; i < pi->field_count; i++) {
     struct packet_field *f = &pi->fields[i];
+    int offset = f->offset;
 
     if (option_quick && f->quick_action == QUICK_HIDE)
       continue;
 
+    if (f->offset < 0) {
+      offset = length*8 + f->offset - 32;
+    }
+
     if (f->value_names != NULL) {
       unsigned long bits;
 
-      bits = get_bits(packet, f->offset, f->width);
+      bits = get_bits(packet, offset, f->width);
       if (!option_quick)
 	  printf("%s", f->value_names[bits]);
       else
 	  printf(f->quick_format, f->quick_names[bits]);
     }
+    else if (f->width == 0) {
+      int length = (data[4] >> 16) & 65535;
+      unsigned long index = offset / 32 + 1;
+      printf("%s=[", f->name);
+      dump_data((unsigned char *)packet+index*4, length);
+      printf("] ");
+    }
     else if (f->width > 32) {
       unsigned long long bits;
       int high_width, low_width;
 
-      high_width = ((f->offset + 31) & ~31) - f->offset;
+      high_width = ((offset + 31) & ~31) - offset;
       low_width = f->width - high_width;
 
-      bits = get_bits(packet, f->offset, high_width);
+      bits = get_bits(packet, offset, high_width);
       bits = (bits << low_width) | 
-	get_bits(packet, f->offset + high_width, low_width);
+	get_bits(packet, offset + high_width, low_width);
 
       if (option_quick) {
 	if (f->quick_action == QUICK_VALUEONLY)
@@ -823,7 +873,7 @@ void decode_link_packet(struct link_pack
     else {
       unsigned int bits;
 
-      bits = get_bits(packet, f->offset, f->width);
+      bits = get_bits(packet, offset, f->width);
 
       if (option_quick) {
 	if (f->quick_action == QUICK_AND3F) {
@@ -843,6 +893,13 @@ void decode_link_packet(struct link_pack
     if (!option_quick && i < pi->field_count - 1)
       printf(", ");
   }
+  
+  if (option_hex) {
+    printf("[");
+    dump_data((unsigned char *)data, length);
+    printf("]");
+  }
+  
   printf("\n");
 }
 
@@ -927,8 +984,7 @@ print_packet(unsigned long *data, size_t
     }
   }
   else {
-    struct link_packet *packet = (struct link_packet *) data;
-    decode_link_packet(packet);
+    decode_link_packet(data, length);
   }
 }
 



