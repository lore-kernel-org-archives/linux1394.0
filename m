Message-Id: <200404042020.i34KKlN8002147@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Call for patches
In-Reply-To: <20040401153735.GV13168@phunnypharm.org>
MIME-Version: 1.0
Content-Type: MULTIPART/mixed; BOUNDARY="-1463798016-846930886-1081110236=:1860"
Content-Transfer-Encoding: BINARY
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr  4 13:22:01 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net, radford@indigita.com

---1463798016-846930886-1081110236=:1860
Content-Type: TEXT/plain; charset=us-ascii

On  1 Apr, Ben Collins wrote:
> Can I get people to resend patches to me that have not been merged in
> the repo? I've got some time to get things merged and sync with Linus
> again.

On 17 Mar, Jim Radford wrote:
> Hi Ben,
> 
> This patch adds a error check before waiting for a logout/login
> response that will never arrive eliminating a needless 1 second delay
> per drive on bus resets.  With this we don't need to ignore timeouts
> anymore since they should be less likely.
> 
> -Jim

I attached Jim's patch from March 17. Looks useful.
(There may be further possibilities to avoid delays in sbp2.)
-- 
Stefan Richter
-=====-=-=-- -=-- --=--
http://arcgraph.de/sr/

---1463798016-846930886-1081110236=:1860
Content-Type: TEXT/plain; name="sbp2-avoid-delay.diff"
Content-Disposition: attachment; filename="sbp2-avoid-delay.diff"

Index: sbp2.c
===================================================================
--- sbp2.c	(revision 1192)
+++ sbp2.c	(working copy)
@@ -1354,10 +1354,15 @@
 
 	atomic_set(&scsi_id->sbp2_login_complete, 0);
 
-	hpsb_node_write(scsi_id->ne, scsi_id->sbp2_management_agent_addr, data, 8);
+	int error = hpsb_node_write(scsi_id->ne,
+	                            scsi_id->sbp2_management_agent_addr,
+	                            data, 8);
+	if (error)
+		return error;
 
 	/* Wait for device to logout...1 second. */
-	sbp2util_down_timeout(&scsi_id->sbp2_login_complete, HZ);
+	if (sbp2util_down_timeout(&scsi_id->sbp2_login_complete, HZ))
+		return -EIO;
 
 	SBP2_INFO("Logged out of SBP-2 device");
 
@@ -1419,7 +1424,11 @@
 
 	atomic_set(&scsi_id->sbp2_login_complete, 0);
 
-	hpsb_node_write(scsi_id->ne, scsi_id->sbp2_management_agent_addr, data, 8);
+	int error = hpsb_node_write(scsi_id->ne,
+	                            scsi_id->sbp2_management_agent_addr,
+	                            data, 8);
+	if (error)
+		return error;
 
 	/*
 	 * Wait for reconnect status (up to 1 second)...

---1463798016-846930886-1081110236=:1860--



