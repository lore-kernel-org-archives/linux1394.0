From: Jody McIntyre <linux1394@modernduck.com>
Subject: [PATCH 6/6] nosy dump: added dump of lock requests and responses.
Message-ID: <20040914172300.GS25801@conscoop.ottawa.on.ca>
References: <20040914160900.GM25801@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20040914160900.GM25801@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 14 10:24:21 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Added dump of lock requests and responses.  Tested with some simple libraw1394
programs.

Signed-off-by: Jody McIntyre <linux1394@modernduck.com>

Index: nosy.quilt/dump.c
===================================================================
--- nosy.quilt.orig/dump.c	2004-09-13 17:56:24.745640184 -0400
+++ nosy.quilt/dump.c	2004-09-14 10:47:35.998207832 -0400
@@ -296,6 +296,51 @@ struct link_packet {
       unsigned long crc; 
     } write_response;
 
+    struct {
+      unsigned int priority : 4;
+      unsigned int tcode : 4;
+      unsigned int rt : 2;
+      unsigned int tlabel : 6;
+      unsigned int destination : 16;
+
+      unsigned int offset_high : 16;
+      unsigned int source : 16;
+
+      unsigned long offset_low;
+
+      unsigned int extended_tcode : 16;
+      unsigned int data_length : 16;
+
+      unsigned long header_crc;
+
+      unsigned char data[]; /* also arg, if included */
+
+      /* crc and ack follow. */
+    } lock_request;
+
+    struct {
+      unsigned int priority : 4;
+      unsigned int tcode : 4;
+      unsigned int rt : 2;
+      unsigned int tlabel : 6;
+      unsigned int destination : 16;
+
+      unsigned int reserved1 : 12;
+      unsigned int rcode : 4;
+      unsigned int source : 16;
+
+      unsigned long reserved2;
+
+      unsigned int extended_tcode : 16;
+      unsigned int data_length : 16;
+
+      unsigned long header_crc;
+
+      unsigned char data[];
+
+      /* crc and ack follow. */
+    } lock_response;
+
   };
 
 };
@@ -445,6 +490,32 @@ static struct packet_info packet_info[] 
   { "lock_response",         "LRS", PACKET_RESPONSE, -1 }
 };
 
+struct lock_info {
+  const char *name;
+  const char *short_name;
+};
+
+static struct lock_info lock_info[] = {
+  { "RESERVED",         "RE" },
+  { "mask_swap",        "MS" },
+  { "compare_swap",     "CS" },
+  { "fetch_add",        "FA" },
+  { "little_add",       "LA" },
+  { "bounded_add",      "BA" },
+  { "wrap_add",         "WA" },
+  { "vendor-dependent", "VD" }
+};
+
+enum {
+  LOCK_RESERVED = 0,
+  LOCK_MASK_SWAP = 1,
+  LOCK_COMPARE_SWAP = 2,
+  LOCK_FETCH_ADD = 3,
+  LOCK_LITTLE_ADD = 4,
+  LOCK_BOUNDED_ADD = 5,
+  LOCK_WRAP_ADD = 6
+};
+
 void
 handle_packet(unsigned long *data, size_t length)
 {
@@ -771,6 +842,74 @@ print_packet(unsigned long *data, size_t
       printf("rcode=%s", rcode_names[packet->read_quadlet_response.rcode]);
       break;
 
+    case TCODE_LOCK_REQUEST:
+      if (!option_quick) {
+	  printf("offs=%012llx, data_length=%d, ext_tcode=%d (%s), ",
+		 offs, packet->lock_request.data_length,
+		 packet->lock_request.extended_tcode,
+		 lock_info[packet->lock_request.extended_tcode].name);
+      }
+      else {
+	  printf("%s offs=%012llx ",
+		 lock_info[packet->lock_request.extended_tcode].short_name,
+		 offs);
+      }
+
+      switch (packet->lock_request.data_length) {
+      case 4:
+	/* Single argument 32-bit little_add/fetch_add */
+	printf("data=");
+	dump_data((unsigned char *)&packet->lock_request.data, 4);
+	break;
+
+      case 8:
+	switch (packet->lock_request.extended_tcode) {
+	case LOCK_LITTLE_ADD:
+	case LOCK_FETCH_ADD:
+	  /* Single argument 64-bit little_add/fetch_add */
+	  printf("data=");
+	  dump_data((unsigned char *)&packet->lock_request.data, 8);
+	  break;
+	default:
+	  /* Two argument 32-bit function */
+	  printf("arg=");
+	  dump_data((unsigned char *)&packet->lock_request.data, 4);
+	  if (!option_quick) printf(", data=");
+	  else printf(" data=");
+	  dump_data((unsigned char *)&packet->lock_request.data+4, 4);
+	}
+        break;
+
+      case 16:
+	/* Two argument 64-bit function */
+	printf("arg=");
+	dump_data((unsigned char *)&packet->lock_request.data, 8);
+	if (!option_quick) printf(", data=");
+	else printf(" data=");
+	dump_data((unsigned char *)&packet->lock_request.data+8, 8);
+	break;
+
+      default:
+	printf("[unrecognized data_length]");
+      }
+      break;
+
+    case TCODE_LOCK_RESPONSE:
+      if (!option_quick) {
+	  printf("rcode=%s, data_length=%d, ext_tcode=%d (%s), old_value=",
+		 rcode_names[packet->lock_response.rcode],
+		 packet->lock_response.data_length,
+		 packet->lock_response.extended_tcode,
+		 lock_info[packet->lock_response.extended_tcode].name);
+      }
+      else {
+	  printf("rcode=%s old_value=",
+		 rcode_names[packet->lock_response.rcode]);
+      }
+      dump_data((unsigned char *)&packet->lock_response.data,
+		packet->lock_response.data_length);
+      break;
+
     default:
       printf(" [packet specific fields]");
     }



