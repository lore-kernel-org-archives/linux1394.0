From: "Kurt Konolige" <konolige@AI.SRI.COM>
Subject: Patch for setting root reliably
Message-ID: <000101c2792a$3a0022f0$2b416b82@ai.sri.com>
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="----=_NextPart_000_0002_01C278EF.8DA14AF0"
In-Reply-To: <20021021173157.GE536@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 10:55:03 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

------=_NextPart_000_0002_01C278EF.8DA14AF0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit

Folks, several months back I went to considerable trouble to track down and
fix the problem with setting root, when multiple devices were on the bus.
This fix works when there is a single cycle-master capable node, which is a
fairly usual case.  I've attached the patch (again) to this message; it
patches the current distribution.

Could you kindly add this patch to the distribution, and tell me when that
occurs?  These patches are important to those of us who run video devices,
and I seem to have trouble getting the keepers of the repository to include
them, even after they've been checked out, like this one.

CHeers --Kurt

------=_NextPart_000_0002_01C278EF.8DA14AF0
Content-Type: text/plain;
	name="rootpatch-svn.txt"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
	filename="rootpatch-svn.txt"

Index: ./ieee1394_core.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- ./ieee1394_core.c
+++ ./.svn/tmp/ieee1394_core.c.62684.00001.tmp	Wed Sep 11 13:19:45 2002
@@ -335,6 +335,7 @@
                         /* selfid stage did not complete without error =
*/
                         HPSB_NOTICE("Error in SelfID stage, =
resetting");
 			host->in_bus_reset =3D 0;
+			/* FIXME: this bus reset won't work... */
                         hpsb_reset_bus(host, LONG_RESET);
                         return;
                 } else {
@@ -353,14 +354,41 @@
                 host->csr.bus_manager_id =3D host->node_id;
         }
=20
-        host->reset_retries =3D 0;
-        if (isroot) host->driver->devctl(host, ACT_CYCLE_MASTER, 1);
+        if (isroot)=20
+	  host->driver->devctl(host, ACT_CYCLE_MASTER, 1);
 	atomic_inc(&host->generation);
 	host->in_bus_reset =3D 0;
         highlevel_host_reset(host);
 }
=20
=20
+void hpsb_check_cycle_master(struct hpsb_host *host)
+{
+  HPSB_INFO("Checking for host IRM cycle master");
+ =20
+  /* check if host is IRM and not ROOT */
+  if (host->is_irm && !host->is_root)
+    {
+      HPSB_NOTICE("Host IRM is not root, resetting");
+      if (host->reset_retries++ < 4)=20
+	{
+	  /* selfid stage did not yield valid cycle master */
+	  hpsb_reset_bus(host, LONG_RESET_ROOT);
+	}=20
+      else=20
+	{
+	  host->reset_retries =3D 0;
+	  HPSB_NOTICE("Stopping out-of-control reset loop");
+	  HPSB_NOTICE("Warning - Cycle Master not set correctly");
+	}
+      return;
+    }
+
+  host->reset_retries =3D 0;
+  HPSB_INFO("Valid cycle master found");
+}
+
+
 void hpsb_packet_sent(struct hpsb_host *host, struct hpsb_packet =
*packet,=20
                       int ackcode)
 {
@@ -1057,6 +1085,7 @@
 EXPORT_SYMBOL(hpsb_bus_reset);
 EXPORT_SYMBOL(hpsb_selfid_received);
 EXPORT_SYMBOL(hpsb_selfid_complete);
+EXPORT_SYMBOL(hpsb_check_cycle_master);
 EXPORT_SYMBOL(hpsb_packet_sent);
 EXPORT_SYMBOL(hpsb_packet_received);
=20
Index: ./ohci1394.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- ./ohci1394.c
+++ ./.svn/tmp/ohci1394.c.62684.00001.tmp	Wed Sep 11 13:19:45 2002
@@ -38,6 +38,7 @@
  *
  * Known bugs:
  * . devctl BUS_RESET arg confusion (reset type or root holdoff?)
+ *   added LONG_RESET_ROOT and SHORT_RESET_ROOT for root holdoff --kk
  */
=20
 /*=20
@@ -841,13 +842,18 @@
 {
 	struct ti_ohci *ohci =3D host->hostdata;
 	int retval =3D 0;
+	int root_holdoff;
 	unsigned long flags;
=20
 	switch (cmd) {
 	case RESET_BUS:
+                root_holdoff =3D attempt_root;
+		if (arg =3D=3D LONG_RESET_ROOT ||=20
+		    arg =3D=3D SHORT_RESET_ROOT)
+		  root_holdoff =3D 1;
 		DBGMSG(ohci->id, "devctl: Bus reset requested%s",
-		       attempt_root ? " and attempting to become root" : "");
-		set_phy_reg_mask (ohci, 1, 0x40 | (attempt_root ? 0x80 : 0));
+		       root_holdoff ? " and attempting to become root" : "");
+		set_phy_reg_mask (ohci, 1, 0x40 | (root_holdoff ? 0x80 : 0));
 		break;
=20
 	case GET_CYCLE_COUNTER:
@@ -1239,6 +1245,9 @@
 		DBGMSG(ohci->id, "PhyReqFilter=3D%08x%08x\n",
 		       reg_read(ohci,OHCI1394_PhyReqFilterHiSet),
 		       reg_read(ohci,OHCI1394_PhyReqFilterLoSet));
+
+		/* see if we have set up cycle master correctly */
+		hpsb_check_cycle_master(ohci->host);
 	}
=20
 	/* Make sure we handle everything, just in case we accidentally
Index: ./ieee1394_core.h
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- ./ieee1394_core.h
+++ ./.svn/tmp/ieee1394_core.h.62684.00001.tmp	Wed Sep 11 13:19:45 2002
@@ -134,6 +134,12 @@
  */
 void hpsb_selfid_complete(struct hpsb_host *host, int phyid, int =
isroot);
=20
+/*=20
+ * Check bus reset results to find cycle master
+ */
+void hpsb_check_cycle_master(struct hpsb_host *host);
+
+
 /*
  * Notify core of sending a packet.  Ackcode is the ack code returned =
for async
  * transmits or ACKX_SEND_ERROR if the transmission failed completely; =
ACKX_NONE
Index: ./hosts.h
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- ./hosts.h
+++ ./.svn/tmp/hosts.h.62684.00001.tmp	Wed Sep 11 13:19:45 2002
@@ -108,7 +108,10 @@
=20
         /* Short (arbitrated) reset -- only available on 1394a capable
            IEEE 1394 capable controllers */
-        SHORT_RESET
+        SHORT_RESET,
+
+	/* Variants, requesting host root access if it's the IRM */
+	LONG_RESET_ROOT, SHORT_RESET_ROOT
 };
=20
 struct hpsb_host_driver {
Index: ./video1394.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- ./video1394.c
+++ ./.svn/tmp/video1394.c.62684.00001.tmp	Wed Sep 11 13:19:45 2002
@@ -196,6 +196,9 @@
 	unsigned long adr;
=20
 	size=3DPAGE_ALIGN(size);
+	if (size =3D=3D 0)
+	  return NULL;
+
 	mem=3Dvmalloc_32(size);
 	if (mem)=20
 	{
@@ -291,21 +294,22 @@
 	d->channel =3D channel;
 	d->num_desc =3D num_desc;
 	d->frame_size =3D buf_size;
-	d->buf_size =3D (d->buf_size + PAGE_SIZE - 1) & ~(PAGE_SIZE - 1);
+	d->buf_size =3D (buf_size + PAGE_SIZE - 1) & ~(PAGE_SIZE - 1);
 	d->last_buffer =3D -1;
 	d->buf =3D NULL;
 	d->ir_prg =3D NULL;
-	init_waitqueue_head(&d->waitq);
=20
 	d->buf =3D rvmalloc(d->num_desc * d->buf_size);
=20
 	if (d->buf =3D=3D NULL) {
 		PRINT(KERN_ERR, ohci->id, "Failed to allocate dma buffer");
-		free_dma_iso_ctx(d);
+		kfree(d);
 		return NULL;
 	}
 	memset(d->buf, 0, d->num_desc * d->buf_size);
=20
+	init_waitqueue_head(&d->waitq);
+
 	if (type =3D=3D OHCI_ISO_RECEIVE)
 		ohci1394_init_iso_tasklet(&d->iso_tasklet, type,
 					  wakeup_dma_ir_ctx,

------=_NextPart_000_0002_01C278EF.8DA14AF0--




