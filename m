Message-Id: <200502050811.j158BD1Q017881@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] Re: [SVN-Commits] rev 1263 - trunk
In-Reply-To: <E1Cwmen-0005nn-Gw@bristol.swissdisk.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb  5 00:11:37 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sf.net>
To: linux1394-devel@lists.sf.net

sbp2: add precautionary log notice to new exit branch from last
patch

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Index: trunk/sbp2.c
===================================================================
--- trunk/sbp2.c	(revision 1263)
+++ trunk/sbp2.c	(working copy)
@@ -907,6 +907,7 @@
 	 * allows someone else to login instead. One second makes sense. */
 	msleep_interruptible(1000);
 	if (signal_pending(current)) {
+		SBP2_WARN("aborting sbp2_start_device due to event");
 		sbp2_remove_device(scsi_id);
 		return -EINTR;
 	}


