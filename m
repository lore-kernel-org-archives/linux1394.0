From: "Kurt Konolige" <konolige@AI.SRI.COM>
Subject: RE: Patch for setting root reliably
Message-ID: <001701c27949$57e8e710$2b416b82@ai.sri.com>
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="----=_NextPart_000_0018_01C2790E.AB8A0F10"
In-Reply-To: 
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 14:38:03 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

------=_NextPart_000_0018_01C2790E.AB8A0F10
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit

Ok, here's a patch that moves the hpsb_selfid_complete() check in ohci1394
to after the bus reset interrupt is re-enabled.  It should work for my cycle
master check, as well as the FIXME problem noted.  I don't think this will
wreck other parts of the bus reset sequence, but someone with more knowledge
than I should check.

Cheers --Kurt

> -----Original Message-----
> From: Kurt Konolige
> Sent: Monday, October 21, 2002 2:15 PM
> To: Ben Collins
> Cc: linux1394-devel@lists.sourceforge.net
> Subject: RE: Patch for setting root reliably
>
>
> About (1) below: actually, I did explain this, in some detail;
> here's an attached message (among many).
>
> About (2) below: I find it hard to believe that if I fix
> ohci1394.c, you can't add that fix because it won't fix something
> else.  I looked briefly at the pcilynx code, and I'm just not
> competent to say what should be done there.  Alternatively, if
> the handle_selfid() call can be moved past the bus interrupt
> reset in the ohci1394 code, that would fix things, too.  But
> again, I don't know enough about the whole system to know if this is ok.
>
> Cheers --Kurt
>
> > -----Original Message-----
> > From: Ben Collins [mailto:bcollins@debian.org]
> > Sent: Monday, October 21, 2002 1:35 PM
> > To: Kurt Konolige
> > Subject: Re: Patch for setting root reliably
> >
> >
> > On Mon, Oct 21, 2002 at 01:27:01PM -0700, Kurt Konolige wrote:
> > > Ben, I just told you -- the system hasn't cleared bus reset
> > when it calls
> > > hpsb_selfid_complete, so you can't put the check for cycle
> master there,
> > > because you can't issue another bus reset, as you have to.
> See also the
> > > code in hspb_selfid_complete() itself -- there's a FIXME I pointed out
> > > (which did make it into the code), where a bus reset is issued
> > for another
> > > reason; but it won't work.  Maybe the solution is to move the
> > > hpsb_selfid_complete() call to after the bus reset int is cleared in
> > > ohci1394.c; but I didn't want to muck with the code that much.
> > If you can
> > > do this, then I can put my patch into hpsb_selfid_complete, and
> > the FIXME
> > > should go away.
> >
> > Fair enough, but there's two points out of this:
> >
> > 1) You didn't explain much of this when you sent the patch. That
> > would have avoided the problem.
> >
> > 2) It still, in it's current state cannot be applied, since it doesn't
> > do anything for pcilynx.
> >
> > How about looking at where the bus reset is cleared, and putting in a
> > callback there to do all this sanity checking (including the one where
> > you placed teh FIXME).
> >
> > --
> > Debian     - http://www.debian.org/
> > Linux 1394 - http://www.linux1394.org/
> > Subversion - http://subversion.tigris.org/
> > Deqo       - http://www.deqo.com/

------=_NextPart_000_0018_01C2790E.AB8A0F10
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
+++ .svn/tmp/ieee1394_core.c.62956.00001.tmp	Mon Oct 21 14:34:59 2002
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
+++ .svn/tmp/ohci1394.c.62956.00001.tmp	Mon Oct 21 14:34:59 2002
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
+++ .svn/tmp/ieee1394_core.h.62956.00001.tmp	Mon Oct 21 14:34:59 2002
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
+++ .svn/tmp/hosts.h.62956.00001.tmp	Mon Oct 21 14:34:59 2002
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
Index: video1394.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- video1394.c
+++ .svn/tmp/video1394.c.62956.00001.tmp	Mon Oct 21 14:34:59 2002
@@ -194,6 +194,9 @@
 	unsigned long adr;
=20
 	size=3DPAGE_ALIGN(size);
+	if (size =3D=3D 0)
+                return NULL;
+
 	mem=3Dvmalloc_32(size);
 	if (mem)=20
 	{

------=_NextPart_000_0018_01C2790E.AB8A0F10--




