From: Olaf Hering <olh@suse.de>
Subject: Re: [PATCH] SPEED_100 -> IEEE1394_SPEED_100
Message-ID: <20030615100214.GA8846@suse.de>
References: <20030614201814.GA18377@suse.de> <20030614212438.GA443@hopper.phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030614212438.GA443@hopper.phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 15 03:03:14 2003
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

 On Sat, Jun 14, Ben Collins wrote:

> On Sat, Jun 14, 2003 at 10:18:14PM +0200, Olaf Hering wrote:
> > Hi,
> > 
> > SPEED_100 is too generic and conflicts with another patch:
> 
> For generic patches like this, please provide them for both trunk and
> branches/linux-2.4.

for s in MAX {1,2,4,8,16,32}00 ; do \
echo $s ;\
for i in `find -name "*.[ch]"` ; do \
mv -v $i $i. ;\
sed "s/SPEED_$s/IEEE1394_SPEED_$s/" < $i.  > $i ;\
done ;\
done

 branches/config-rom-2.4/amdtp.c                 |    2 +-
 branches/config-rom-2.4/cmp.c                   |    2 +-
 branches/config-rom-2.4/dv1394-private.h        |    2 +-
 branches/config-rom-2.4/eth1394.c               |    8 ++++----
 branches/config-rom-2.4/ieee1394.h              |   14 +++++++-------
 branches/config-rom-2.4/ieee1394_core.c         |    2 +-
 branches/config-rom-2.4/ieee1394_transactions.c |    2 +-
 branches/config-rom-2.4/iso.h                   |    2 +-
 branches/config-rom-2.4/sbp2.c                  |    6 +++---
 branches/config-rom-2.4/video1394.c             |    2 +-
 branches/linux-2.4/amdtp.c                      |    2 +-
 branches/linux-2.4/cmp.c                        |    2 +-
 branches/linux-2.4/dv1394-private.h             |    2 +-
 branches/linux-2.4/eth1394.c                    |    8 ++++----
 branches/linux-2.4/ieee1394.h                   |   14 +++++++-------
 branches/linux-2.4/ieee1394_core.c              |    2 +-
 branches/linux-2.4/ieee1394_transactions.c      |    2 +-
 branches/linux-2.4/iso.h                        |    2 +-
 branches/linux-2.4/sbp2.c                       |    6 +++---
 branches/linux-2.4/video1394.c                  |    2 +-
 trunk/amdtp.c                                   |    2 +-
 trunk/cmp.c                                     |    2 +-
 trunk/dv1394-private.h                          |    2 +-
 trunk/eth1394.c                                 |    8 ++++----
 trunk/ieee1394.h                                |   14 +++++++-------
 trunk/ieee1394_core.c                           |    2 +-
 trunk/ieee1394_transactions.c                   |    2 +-
 trunk/iso.h                                     |    2 +-
 trunk/sbp2.c                                    |    6 +++---
 trunk/video1394.c                               |    2 +-
 30 files changed, 63 insertions(+), 63 deletions(-)


Index: trunk/iso.h
===================================================================
--- trunk/iso.h	(revision 954)
+++ trunk/iso.h	(working copy)
@@ -66,7 +66,7 @@ struct hpsb_iso {
 	/* wait for buffer space */
 	wait_queue_head_t waitq;
 
-	int speed; /* SPEED_100, 200, or 400 */
+	int speed; /* IEEE1394_SPEED_100, 200, or 400 */
 	int channel; /* -1 if multichannel */
 
 	/* greatest # of packets between interrupts - controls
Index: trunk/ieee1394_core.c
===================================================================
--- trunk/ieee1394_core.c	(revision 954)
+++ trunk/ieee1394_core.c	(working copy)
@@ -289,7 +289,7 @@ static void build_speed_map(struct hpsb_
 
         for (i = 0; i < (nodecount * 64); i += 64) {
                 for (j = 0; j < nodecount; j++) {
-                        map[i+j] = SPEED_MAX;
+                        map[i+j] = IEEE1394_SPEED_MAX;
                 }
         }
 
Index: trunk/amdtp.c
===================================================================
--- trunk/amdtp.c	(revision 954)
+++ trunk/amdtp.c	(working copy)
@@ -732,7 +732,7 @@ static void fill_packet(struct stream *s
 
 	/* Fill IEEE1394 headers */
 	packet->db->header_desc.header[0] =
-		(SPEED_100 << 16) | (0x01 << 14) | 
+		(IEEE1394_SPEED_100 << 16) | (0x01 << 14) | 
 		(s->iso_channel << 8) | (TCODE_ISO_DATA << 4);
 	packet->db->header_desc.header[1] = size << 16;
 	
Index: trunk/dv1394-private.h
===================================================================
--- trunk/dv1394-private.h	(revision 954)
+++ trunk/dv1394-private.h	(working copy)
@@ -97,7 +97,7 @@ static inline void fill_output_more_imme
 	omi->q[3] = 0;
 	
 	/* IT packet header */
-	omi->q[4] = cpu_to_le32(  (0x0 << 16)  /* DMA_SPEED_100 */
+	omi->q[4] = cpu_to_le32(  (0x0 << 16)  /* DMA_IEEE1394_SPEED_100 */
 				  | (tag << 14)
 				  | (channel << 8)
 				  | (TCODE_ISO_DATA << 4) 
Index: trunk/ieee1394_transactions.c
===================================================================
--- trunk/ieee1394_transactions.c	(revision 954)
+++ trunk/ieee1394_transactions.c	(working copy)
@@ -95,7 +95,7 @@ static void fill_phy_packet(struct hpsb_
         packet->data_size = 0;
         packet->expect_response = 0;
         packet->type = hpsb_raw;             /* No CRC added */
-        packet->speed_code = SPEED_100; /* Force speed to be 100Mbps */
+        packet->speed_code = IEEE1394_SPEED_100; /* Force speed to be 100Mbps */
 }
 
 static void fill_async_stream_packet(struct hpsb_packet *packet, int length,
Index: trunk/eth1394.c
===================================================================
--- trunk/eth1394.c	(revision 954)
+++ trunk/eth1394.c	(working copy)
@@ -328,11 +328,11 @@ static void ether1394_reset_priv (struct
 #if 0
 /* Compile this out to make testing of fragmented broadcast datagrams
  * easier. */
-	priv->sspd[ALL_NODES] = SPEED_MAX;
-	priv->maxpayload[ALL_NODES] = eth1394_speedto_maxpayload[SPEED_MAX];
+	priv->sspd[ALL_NODES] = IEEE1394_SPEED_MAX;
+	priv->maxpayload[ALL_NODES] = eth1394_speedto_maxpayload[IEEE1394_SPEED_MAX];
 #else
-	priv->sspd[ALL_NODES] = SPEED_100;
-	priv->maxpayload[ALL_NODES] = eth1394_speedto_maxpayload[SPEED_100];
+	priv->sspd[ALL_NODES] = IEEE1394_SPEED_100;
+	priv->maxpayload[ALL_NODES] = eth1394_speedto_maxpayload[IEEE1394_SPEED_100];
 #endif
 
 	priv->bc_state = ETHER1394_BC_CHECK;
Index: trunk/sbp2.c
===================================================================
--- trunk/sbp2.c	(revision 954)
+++ trunk/sbp2.c	(working copy)
@@ -93,7 +93,7 @@ static char version[] __devinitdata =
  * (probably due to PCI latency/throughput issues with the part). You can
  * bump down the speed if you are running into problems.
  */
-static int max_speed = SPEED_MAX;
+static int max_speed = IEEE1394_SPEED_MAX;
 module_param(max_speed, int, 0644);
 MODULE_PARM_DESC(max_speed, "Force max speed (3 = 800mb, 2 = 400mb default, 1 = 200mb, 0 = 100mb)");
 
@@ -780,8 +780,8 @@ static int sbp2_start_ud(struct sbp2scsi
 
 		scsi_id->ne = ud->ne;
 		scsi_id->hi = hi;
-		scsi_id->speed_code = SPEED_100;
-		scsi_id->max_payload_size = sbp2_speedto_max_payload[SPEED_100];
+		scsi_id->speed_code = IEEE1394_SPEED_100;
+		scsi_id->max_payload_size = sbp2_speedto_max_payload[IEEE1394_SPEED_100];
 		atomic_set(&scsi_id->sbp2_login_complete, 0);
 		INIT_LIST_HEAD(&scsi_id->sbp2_command_orb_inuse);
 		INIT_LIST_HEAD(&scsi_id->sbp2_command_orb_completed);
Index: trunk/cmp.c
===================================================================
--- trunk/cmp.c	(revision 954)
+++ trunk/cmp.c	(working copy)
@@ -138,7 +138,7 @@ static void cmp_add_host(struct hpsb_hos
 	}
 
 	ch->host = host;
-	ch->u.ompr.rate = SPEED_100;
+	ch->u.ompr.rate = IEEE1394_SPEED_100;
 	ch->u.ompr.bcast_channel_base = 63;
 	ch->u.ompr.nplugs = 2;
 
Index: trunk/video1394.c
===================================================================
--- trunk/video1394.c	(revision 954)
+++ trunk/video1394.c	(working copy)
@@ -589,7 +589,7 @@ static void initialize_dma_it_prg(struct
 		it_prg[i].begin.status = 0;
 		
 		it_prg[i].data[0] = cpu_to_le32(
-			(SPEED_100 << 16) 
+			(IEEE1394_SPEED_100 << 16) 
 			| (/* tag */ 1 << 14)
 			| (d->channel << 8) 
 			| (TCODE_ISO_DATA << 4));
Index: trunk/ieee1394.h
===================================================================
--- trunk/ieee1394.h	(revision 954)
+++ trunk/ieee1394.h	(working copy)
@@ -46,14 +46,14 @@
 #define ACKX_TIMEOUT             (-4)
 
 
-#define SPEED_100		0x00
-#define SPEED_200		0x01
-#define SPEED_400		0x02
-#define SPEED_800		0x03
-#define SPEED_1600		0x04
-#define SPEED_3200		0x05
+#define IEEE1394_SPEED_100		0x00
+#define IEEE1394_SPEED_200		0x01
+#define IEEE1394_SPEED_400		0x02
+#define IEEE1394_SPEED_800		0x03
+#define IEEE1394_SPEED_1600		0x04
+#define IEEE1394_SPEED_3200		0x05
 /* The current highest tested speed supported by the subsystem */
-#define SPEED_MAX		SPEED_800
+#define IEEE1394_SPEED_MAX		IEEE1394_SPEED_800
 
 /* Maps speed values above to a string representation */
 extern const char *hpsb_speedto_str[];
Index: branches/linux-2.4/iso.h
===================================================================
--- branches/linux-2.4/iso.h	(revision 954)
+++ branches/linux-2.4/iso.h	(working copy)
@@ -66,7 +66,7 @@ struct hpsb_iso {
 	/* wait for buffer space */
 	wait_queue_head_t waitq;
 
-	int speed; /* SPEED_100, 200, or 400 */
+	int speed; /* IEEE1394_SPEED_100, 200, or 400 */
 	int channel; /* -1 if multichannel */
 
 	/* greatest # of packets between interrupts - controls
Index: branches/linux-2.4/ieee1394_core.c
===================================================================
--- branches/linux-2.4/ieee1394_core.c	(revision 954)
+++ branches/linux-2.4/ieee1394_core.c	(working copy)
@@ -286,7 +286,7 @@ static void build_speed_map(struct hpsb_
 
         for (i = 0; i < (nodecount * 64); i += 64) {
                 for (j = 0; j < nodecount; j++) {
-                        map[i+j] = SPEED_MAX;
+                        map[i+j] = IEEE1394_SPEED_MAX;
                 }
         }
 
Index: branches/linux-2.4/amdtp.c
===================================================================
--- branches/linux-2.4/amdtp.c	(revision 954)
+++ branches/linux-2.4/amdtp.c	(working copy)
@@ -732,7 +732,7 @@ static void fill_packet(struct stream *s
 
 	/* Fill IEEE1394 headers */
 	packet->db->header_desc.header[0] =
-		(SPEED_100 << 16) | (0x01 << 14) | 
+		(IEEE1394_SPEED_100 << 16) | (0x01 << 14) | 
 		(s->iso_channel << 8) | (TCODE_ISO_DATA << 4);
 	packet->db->header_desc.header[1] = size << 16;
 	
Index: branches/linux-2.4/dv1394-private.h
===================================================================
--- branches/linux-2.4/dv1394-private.h	(revision 954)
+++ branches/linux-2.4/dv1394-private.h	(working copy)
@@ -97,7 +97,7 @@ static inline void fill_output_more_imme
 	omi->q[3] = 0;
 	
 	/* IT packet header */
-	omi->q[4] = cpu_to_le32(  (0x0 << 16)  /* DMA_SPEED_100 */
+	omi->q[4] = cpu_to_le32(  (0x0 << 16)  /* DMA_IEEE1394_SPEED_100 */
 				  | (tag << 14)
 				  | (channel << 8)
 				  | (TCODE_ISO_DATA << 4) 
Index: branches/linux-2.4/ieee1394_transactions.c
===================================================================
--- branches/linux-2.4/ieee1394_transactions.c	(revision 954)
+++ branches/linux-2.4/ieee1394_transactions.c	(working copy)
@@ -95,7 +95,7 @@ static void fill_phy_packet(struct hpsb_
         packet->data_size = 0;
         packet->expect_response = 0;
         packet->type = hpsb_raw;             /* No CRC added */
-        packet->speed_code = SPEED_100; /* Force speed to be 100Mbps */
+        packet->speed_code = IEEE1394_SPEED_100; /* Force speed to be 100Mbps */
 }
 
 static void fill_async_stream_packet(struct hpsb_packet *packet, int length,
Index: branches/linux-2.4/eth1394.c
===================================================================
--- branches/linux-2.4/eth1394.c	(revision 954)
+++ branches/linux-2.4/eth1394.c	(working copy)
@@ -328,11 +328,11 @@ static void ether1394_reset_priv (struct
 #if 0
 /* Compile this out to make testing of fragmented broadcast datagrams
  * easier. */
-	priv->sspd[ALL_NODES] = SPEED_MAX;
-	priv->maxpayload[ALL_NODES] = eth1394_speedto_maxpayload[SPEED_MAX];
+	priv->sspd[ALL_NODES] = IEEE1394_SPEED_MAX;
+	priv->maxpayload[ALL_NODES] = eth1394_speedto_maxpayload[IEEE1394_SPEED_MAX];
 #else
-	priv->sspd[ALL_NODES] = SPEED_100;
-	priv->maxpayload[ALL_NODES] = eth1394_speedto_maxpayload[SPEED_100];
+	priv->sspd[ALL_NODES] = IEEE1394_SPEED_100;
+	priv->maxpayload[ALL_NODES] = eth1394_speedto_maxpayload[IEEE1394_SPEED_100];
 #endif
 
 	priv->bc_state = ETHER1394_BC_CHECK;
Index: branches/linux-2.4/sbp2.c
===================================================================
--- branches/linux-2.4/sbp2.c	(revision 954)
+++ branches/linux-2.4/sbp2.c	(working copy)
@@ -103,7 +103,7 @@ static char version[] __devinitdata =
  */
 MODULE_PARM(sbp2_max_speed,"i");
 MODULE_PARM_DESC(sbp2_max_speed, "Force max speed (3 = 800mb, 2 = 400mb default, 1 = 200mb, 0 = 100mb)");
-static int sbp2_max_speed = SPEED_MAX;
+static int sbp2_max_speed = IEEE1394_SPEED_MAX;
 
 /*
  * Set sbp2_serialize_io to 1 if you'd like only one scsi command sent
@@ -807,8 +807,8 @@ static int sbp2_start_ud(struct sbp2scsi
 
 		scsi_id->ne = ud->ne;
 		scsi_id->hi = hi;
-		scsi_id->speed_code = SPEED_100;
-		scsi_id->max_payload_size = sbp2_speedto_max_payload[SPEED_100];
+		scsi_id->speed_code = IEEE1394_SPEED_100;
+		scsi_id->max_payload_size = sbp2_speedto_max_payload[IEEE1394_SPEED_100];
 		atomic_set(&scsi_id->sbp2_login_complete, 0);
 		INIT_LIST_HEAD(&scsi_id->sbp2_command_orb_inuse);
 		INIT_LIST_HEAD(&scsi_id->sbp2_command_orb_completed);
Index: branches/linux-2.4/cmp.c
===================================================================
--- branches/linux-2.4/cmp.c	(revision 954)
+++ branches/linux-2.4/cmp.c	(working copy)
@@ -137,7 +137,7 @@ static void cmp_add_host(struct hpsb_hos
 	}
 
 	ch->host = host;
-	ch->u.ompr.rate = SPEED_100;
+	ch->u.ompr.rate = IEEE1394_SPEED_100;
 	ch->u.ompr.bcast_channel_base = 63;
 	ch->u.ompr.nplugs = 2;
 
Index: branches/linux-2.4/video1394.c
===================================================================
--- branches/linux-2.4/video1394.c	(revision 954)
+++ branches/linux-2.4/video1394.c	(working copy)
@@ -594,7 +594,7 @@ static void initialize_dma_it_prg(struct
 		it_prg[i].begin.status = 0;
 		
 		it_prg[i].data[0] = cpu_to_le32(
-			(SPEED_100 << 16) 
+			(IEEE1394_SPEED_100 << 16) 
 			| (/* tag */ 1 << 14)
 			| (d->channel << 8) 
 			| (TCODE_ISO_DATA << 4));
Index: branches/linux-2.4/ieee1394.h
===================================================================
--- branches/linux-2.4/ieee1394.h	(revision 954)
+++ branches/linux-2.4/ieee1394.h	(working copy)
@@ -46,14 +46,14 @@
 #define ACKX_TIMEOUT             (-4)
 
 
-#define SPEED_100		0x00
-#define SPEED_200		0x01
-#define SPEED_400		0x02
-#define SPEED_800		0x03
-#define SPEED_1600		0x04
-#define SPEED_3200		0x05
+#define IEEE1394_SPEED_100		0x00
+#define IEEE1394_SPEED_200		0x01
+#define IEEE1394_SPEED_400		0x02
+#define IEEE1394_SPEED_800		0x03
+#define IEEE1394_SPEED_1600		0x04
+#define IEEE1394_SPEED_3200		0x05
 /* The current highest tested speed supported by the subsystem */
-#define SPEED_MAX		SPEED_800
+#define IEEE1394_SPEED_MAX		IEEE1394_SPEED_800
 
 /* Maps speed values above to a string representation */
 extern const char *hpsb_speedto_str[];
Index: branches/config-rom-2.4/iso.h
===================================================================
--- branches/config-rom-2.4/iso.h	(revision 954)
+++ branches/config-rom-2.4/iso.h	(working copy)
@@ -66,7 +66,7 @@ struct hpsb_iso {
 	/* wait for buffer space */
 	wait_queue_head_t waitq;
 
-	int speed; /* SPEED_100, 200, or 400 */
+	int speed; /* IEEE1394_SPEED_100, 200, or 400 */
 	int channel; /* -1 if multichannel */
 
 	/* greatest # of packets between interrupts - controls
Index: branches/config-rom-2.4/ieee1394_core.c
===================================================================
--- branches/config-rom-2.4/ieee1394_core.c	(revision 954)
+++ branches/config-rom-2.4/ieee1394_core.c	(working copy)
@@ -286,7 +286,7 @@ static void build_speed_map(struct hpsb_
 
         for (i = 0; i < (nodecount * 64); i += 64) {
                 for (j = 0; j < nodecount; j++) {
-                        map[i+j] = SPEED_MAX;
+                        map[i+j] = IEEE1394_SPEED_MAX;
                 }
         }
 
Index: branches/config-rom-2.4/amdtp.c
===================================================================
--- branches/config-rom-2.4/amdtp.c	(revision 954)
+++ branches/config-rom-2.4/amdtp.c	(working copy)
@@ -732,7 +732,7 @@ static void fill_packet(struct stream *s
 
 	/* Fill IEEE1394 headers */
 	packet->db->header_desc.header[0] =
-		(SPEED_100 << 16) | (0x01 << 14) | 
+		(IEEE1394_SPEED_100 << 16) | (0x01 << 14) | 
 		(s->iso_channel << 8) | (TCODE_ISO_DATA << 4);
 	packet->db->header_desc.header[1] = size << 16;
 	
Index: branches/config-rom-2.4/dv1394-private.h
===================================================================
--- branches/config-rom-2.4/dv1394-private.h	(revision 954)
+++ branches/config-rom-2.4/dv1394-private.h	(working copy)
@@ -97,7 +97,7 @@ static inline void fill_output_more_imme
 	omi->q[3] = 0;
 	
 	/* IT packet header */
-	omi->q[4] = cpu_to_le32(  (0x0 << 16)  /* DMA_SPEED_100 */
+	omi->q[4] = cpu_to_le32(  (0x0 << 16)  /* DMA_IEEE1394_SPEED_100 */
 				  | (tag << 14)
 				  | (channel << 8)
 				  | (TCODE_ISO_DATA << 4) 
Index: branches/config-rom-2.4/ieee1394_transactions.c
===================================================================
--- branches/config-rom-2.4/ieee1394_transactions.c	(revision 954)
+++ branches/config-rom-2.4/ieee1394_transactions.c	(working copy)
@@ -95,7 +95,7 @@ static void fill_phy_packet(struct hpsb_
         packet->data_size = 0;
         packet->expect_response = 0;
         packet->type = hpsb_raw;             /* No CRC added */
-        packet->speed_code = SPEED_100; /* Force speed to be 100Mbps */
+        packet->speed_code = IEEE1394_SPEED_100; /* Force speed to be 100Mbps */
 }
 
 static void fill_async_stream_packet(struct hpsb_packet *packet, int length,
Index: branches/config-rom-2.4/eth1394.c
===================================================================
--- branches/config-rom-2.4/eth1394.c	(revision 954)
+++ branches/config-rom-2.4/eth1394.c	(working copy)
@@ -328,11 +328,11 @@ static void ether1394_reset_priv (struct
 #if 0
 /* Compile this out to make testing of fragmented broadcast datagrams
  * easier. */
-	priv->sspd[ALL_NODES] = SPEED_MAX;
-	priv->maxpayload[ALL_NODES] = eth1394_speedto_maxpayload[SPEED_MAX];
+	priv->sspd[ALL_NODES] = IEEE1394_SPEED_MAX;
+	priv->maxpayload[ALL_NODES] = eth1394_speedto_maxpayload[IEEE1394_SPEED_MAX];
 #else
-	priv->sspd[ALL_NODES] = SPEED_100;
-	priv->maxpayload[ALL_NODES] = eth1394_speedto_maxpayload[SPEED_100];
+	priv->sspd[ALL_NODES] = IEEE1394_SPEED_100;
+	priv->maxpayload[ALL_NODES] = eth1394_speedto_maxpayload[IEEE1394_SPEED_100];
 #endif
 
 	priv->bc_state = ETHER1394_BC_CHECK;
Index: branches/config-rom-2.4/sbp2.c
===================================================================
--- branches/config-rom-2.4/sbp2.c	(revision 954)
+++ branches/config-rom-2.4/sbp2.c	(working copy)
@@ -103,7 +103,7 @@ static char version[] __devinitdata =
  */
 MODULE_PARM(sbp2_max_speed,"i");
 MODULE_PARM_DESC(sbp2_max_speed, "Force max speed (3 = 800mb, 2 = 400mb default, 1 = 200mb, 0 = 100mb)");
-static int sbp2_max_speed = SPEED_MAX;
+static int sbp2_max_speed = IEEE1394_SPEED_MAX;
 
 /*
  * Set sbp2_serialize_io to 1 if you'd like only one scsi command sent
@@ -807,8 +807,8 @@ static int sbp2_start_ud(struct sbp2scsi
 
 		scsi_id->ne = ud->ne;
 		scsi_id->hi = hi;
-		scsi_id->speed_code = SPEED_100;
-		scsi_id->max_payload_size = sbp2_speedto_max_payload[SPEED_100];
+		scsi_id->speed_code = IEEE1394_SPEED_100;
+		scsi_id->max_payload_size = sbp2_speedto_max_payload[IEEE1394_SPEED_100];
 		atomic_set(&scsi_id->sbp2_login_complete, 0);
 		INIT_LIST_HEAD(&scsi_id->sbp2_command_orb_inuse);
 		INIT_LIST_HEAD(&scsi_id->sbp2_command_orb_completed);
Index: branches/config-rom-2.4/cmp.c
===================================================================
--- branches/config-rom-2.4/cmp.c	(revision 954)
+++ branches/config-rom-2.4/cmp.c	(working copy)
@@ -137,7 +137,7 @@ static void cmp_add_host(struct hpsb_hos
 	}
 
 	ch->host = host;
-	ch->u.ompr.rate = SPEED_100;
+	ch->u.ompr.rate = IEEE1394_SPEED_100;
 	ch->u.ompr.bcast_channel_base = 63;
 	ch->u.ompr.nplugs = 2;
 
Index: branches/config-rom-2.4/video1394.c
===================================================================
--- branches/config-rom-2.4/video1394.c	(revision 954)
+++ branches/config-rom-2.4/video1394.c	(working copy)
@@ -594,7 +594,7 @@ static void initialize_dma_it_prg(struct
 		it_prg[i].begin.status = 0;
 		
 		it_prg[i].data[0] = cpu_to_le32(
-			(SPEED_100 << 16) 
+			(IEEE1394_SPEED_100 << 16) 
 			| (/* tag */ 1 << 14)
 			| (d->channel << 8) 
 			| (TCODE_ISO_DATA << 4));
Index: branches/config-rom-2.4/ieee1394.h
===================================================================
--- branches/config-rom-2.4/ieee1394.h	(revision 954)
+++ branches/config-rom-2.4/ieee1394.h	(working copy)
@@ -46,14 +46,14 @@
 #define ACKX_TIMEOUT             (-4)
 
 
-#define SPEED_100		0x00
-#define SPEED_200		0x01
-#define SPEED_400		0x02
-#define SPEED_800		0x03
-#define SPEED_1600		0x04
-#define SPEED_3200		0x05
+#define IEEE1394_SPEED_100		0x00
+#define IEEE1394_SPEED_200		0x01
+#define IEEE1394_SPEED_400		0x02
+#define IEEE1394_SPEED_800		0x03
+#define IEEE1394_SPEED_1600		0x04
+#define IEEE1394_SPEED_3200		0x05
 /* The current highest tested speed supported by the subsystem */
-#define SPEED_MAX		SPEED_800
+#define IEEE1394_SPEED_MAX		IEEE1394_SPEED_800
 
 /* Maps speed values above to a string representation */
 extern const char *hpsb_speedto_str[];
-- 
USB is for mice, FireWire is for men!



