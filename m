Message-Id: <200507092111.j69LBW5Y014611@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] remove locking from sbp2scsi_complete_command (merge from
 2.6.13)
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 14:12:12 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Taken from a patch by James Bottomley from May, submitted to Linus' tree
by Jeff Garzik on June 17:
"The SCSI ->done() hook should not be called from inside a spinlock."

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>


Index: trunk/sbp2.c
===================================================================
--- trunk/sbp2.c	(revision 1301)
+++ trunk/sbp2.c	(working copy)
@@ -2580,8 +2580,6 @@
 				      u32 scsi_status, struct scsi_cmnd *SCpnt,
 				      void (*done)(struct scsi_cmnd *))
 {
-	unsigned long flags;
-
 	SBP2_DEBUG("sbp2scsi_complete_command");
 
 	/*
@@ -2680,11 +2678,7 @@
 	/*
 	 * Tell scsi stack that we're done with this command
 	 */
-	spin_lock_irqsave(scsi_id->scsi_host->host_lock,flags);
 	done (SCpnt);
-	spin_unlock_irqrestore(scsi_id->scsi_host->host_lock,flags);
-
-	return;
 }
 
 





