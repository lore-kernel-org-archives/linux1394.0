From: "Kurt Konolige" <konolige@AI.SRI.COM>
Subject: RE: Cycle master patch
Message-ID: <002301c27af3$9bd319e0$2b416b82@ai.sri.com>
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="----=_NextPart_000_0024_01C27AB8.EF7441E0"
In-Reply-To: <20021023233630.GN536@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 23 17:31:07 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.

------=_NextPart_000_0024_01C27AB8.EF7441E0
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit

I revised it and resent it.  The call to handle_selfid now comes after the
bus reset int is reset, and the hpsb call contains the cycle master check,
so pcilynx should find it if it calls the hpsb routines.

Just for reference, I've attached the patch again.  I also took out the size
= 0 check in video1394, as unnecessary.


Kurt

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Ben
> Collins
> Sent: Wednesday, October 23, 2002 4:37 PM
> To: Kurt Konolige
> Cc: linux1394-devel
> Subject: Re: Cycle master patch
>
>
> On Wed, Oct 23, 2002 at 03:44:57PM -0700, Kurt Konolige wrote:
> > I just checked, and the cycle master patch I re-submitted
> hasn't been put
> > into the SVN repository.  Is it going to be added soon?
>
> I thought it was fairly obvious that it wasn't suitable as is.
>
> --
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> Deqo       - http://www.deqo.com/
>
>
> -------------------------------------------------------
> This sf.net email is sponsored by: Influence the future
> of Java(TM) technology. Join the Java Community
> Process(SM) (JCP(SM)) program now.
> http://ads.sourceforge.net/cgi-bin/redirect.pl?sunm0002en
>
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

------=_NextPart_000_0024_01C27AB8.EF7441E0
Content-Type: text/plain;
	name="rootpatch-svn.txt"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
	filename="rootpatch-svn.txt"

Index: ieee1394_core.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- ieee1394_core.c
+++ .svn/tmp/ieee1394_core.c.62988.00001.tmp	Wed Oct 23 17:30:27 2002
@@ -376,6 +376,7 @@
                         /* selfid stage did not complete without error =
*/
                         HPSB_NOTICE("Error in SelfID stage, =
resetting");
 			host->in_bus_reset =3D 0;
+			/* this should work from ohci1394 now... */
                         hpsb_reset_bus(host, LONG_RESET);
                         return;
                 } else {
@@ -401,7 +402,6 @@
                 host->is_irm =3D 0;
         }
=20
-        host->reset_retries =3D 0;
         if (isroot) {
 		host->driver->devctl(host, ACT_CYCLE_MASTER, 1);
 		host->is_cycmst =3D 1;
@@ -409,6 +409,32 @@
 	atomic_inc(&host->generation);
 	host->in_bus_reset =3D 0;
         highlevel_host_reset(host);
+
+        /* check for common cycle master error */
+        hpsb_check_cycle_master(host);
+}
+
+
+void hpsb_check_cycle_master(struct hpsb_host *host)
+{
+        HPSB_INFO("Checking for host IRM cycle master");
+ =20
+  /* check if host is IRM and not ROOT */
+        if (host->is_irm && !host->is_root) {
+                HPSB_NOTICE("Host IRM is not root, resetting");
+                if (host->reset_retries++ < 4) {
+	                /* selfid stage did not yield valid cycle master */
+	                hpsb_reset_bus(host, LONG_RESET_ROOT);
+	        } else {
+	                host->reset_retries =3D 0;
+	                HPSB_NOTICE("Stopping out-of-control reset loop");
+	                HPSB_NOTICE("Warning - Cycle Master not set =
correctly");
+	        }
+                return;
+        }
+
+        host->reset_retries =3D 0;
+        HPSB_INFO("Valid cycle master found");
 }
=20
=20
@@ -1213,6 +1239,7 @@
 EXPORT_SYMBOL(hpsb_bus_reset);
 EXPORT_SYMBOL(hpsb_selfid_received);
 EXPORT_SYMBOL(hpsb_selfid_complete);
+EXPORT_SYMBOL(hpsb_check_cycle_master);
 EXPORT_SYMBOL(hpsb_packet_sent);
 EXPORT_SYMBOL(hpsb_packet_received);
 EXPORT_SYMBOL(ieee1394_register_chardev);
Index: ohci1394.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- ohci1394.c
+++ .svn/tmp/ohci1394.c.62988.00001.tmp	Wed Oct 23 17:30:27 2002
@@ -38,6 +38,7 @@
  *
  * Known bugs:
  * . devctl BUS_RESET arg confusion (reset type or root holdoff?)
+ *   added LONG_RESET_ROOT and SHORT_RESET_ROOT for root holdoff --kk
  */
=20
 /*=20
@@ -339,8 +340,6 @@
=20
 	DBGMSG(ohci->id, "SelfID complete");
=20
-	hpsb_selfid_complete(host, phyid, isroot);
-
 	return;
 }
=20
@@ -843,13 +842,18 @@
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
@@ -1172,6 +1176,7 @@
 		event &=3D ~OHCI1394_isochTx;
 	}
 	if (event & OHCI1394_selfIDComplete) {
+	        int selfid_ok =3D 0;
 		if (host->in_bus_reset) {
 			node_id =3D reg_read(ohci, OHCI1394_NodeID);=20
=20
@@ -1193,6 +1198,7 @@
=20
 				handle_selfid(ohci, host,=20
 					      phyid, isroot);
+				selfid_ok =3D 1;
 			} else {
 				PRINT(KERN_ERR, ohci->id,=20
 				      "SelfID interrupt received, but "
@@ -1241,6 +1247,10 @@
 		DBGMSG(ohci->id, "PhyReqFilter=3D%08x%08x\n",
 		       reg_read(ohci,OHCI1394_PhyReqFilterHiSet),
 		       reg_read(ohci,OHCI1394_PhyReqFilterLoSet));
+
+		/* issue the subsystem request */
+		if (selfid_ok)
+        		hpsb_selfid_complete(host, phyid, isroot);
 	}
=20
 	/* Make sure we handle everything, just in case we accidentally
Index: ieee1394_core.h
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- ieee1394_core.h
+++ .svn/tmp/ieee1394_core.h.62988.00001.tmp	Wed Oct 23 17:30:28 2002
@@ -140,6 +140,12 @@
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
Index: hosts.h
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- hosts.h
+++ .svn/tmp/hosts.h.62988.00001.tmp	Wed Oct 23 17:30:28 2002
@@ -111,7 +111,10 @@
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

------=_NextPart_000_0024_01C27AB8.EF7441E0--




