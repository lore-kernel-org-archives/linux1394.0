Message-ID: <BAY120-DAV15B5D051DBB821F5634BE1B02B0@phx.gbl>
From: "will" <nodenet@hotmail.com>
Subject: RE: [PATCH 2.6.18-rc6-mm1] ieee1394: sbp2: slightly reorder
	sbp2scsi_abort
Date: Tue, 12 Sep 2006 10:36:12 +0100
Message-ID: <005801c6d64e$e2721bc0$1601a8c0@FDIWWI003>
MIME-Version: 1.0
In-Reply-To: <tkrat.0508329ebccd5c6f@s5r6.in-berlin.de>
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Stefan Richter' <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi Stefan,

Once again thanks for all your help. I've loaded the 156 patch recompiled
and tested, I've also tested with the slight reorder sbp2scsi_abort you
posted yesterday. Although nothing is worse the same problems seem to be
re-occurring. I ran out of time yesterday otherwise I'd of enabled some
logging and posted it so you can see exactly what is going on.

You were quite right about the use of SUCCESS / FAILURE with the handlers, I
miss read the code sorry about that. The relevant stub calls the appropriate
error handler, then returns something along the lines of
list_empty(WorkQueue) afterwards ... not sure how relevant that is of
course. 

I've also recompiled IEEE1394 as a module and tried unloading/reloading the
module. After the failure has happened the module has a lot of trouble
unloading, it tries to issue an Xwrite which then eventually aborts, and
retries this a number of times. This doesn't seem to help much as the driver
is unable to reconnect when it reloads. I guess I probably need to do the
same thing with the SCSI drivers / layer etc.

Thanks for your help again, do you think that there is a more aggressive
error recovery strategy which could be applied if the 1st one fails (making
use of the escalating SCSI error handling routines). For example sort of
re-initialisation code?

When I respond to mails should I reply directly to you or straight to
linux1394-devel@lists.sourceforge.net or cc the list etc?

Regards

Will Wiseman


-----Original Message-----
From: linux1394-devel-bounces@lists.sourceforge.net
[mailto:linux1394-devel-bounces@lists.sourceforge.net] On Behalf Of Stefan
Richter
Sent: 11 September 2006 19:17
To: linux1394-devel@lists.sourceforge.net
Cc: linux-scsi@vger.kernel.org
Subject: [PATCH 2.6.18-rc6-mm1] ieee1394: sbp2: slightly reorder
sbp2scsi_abort

Put the target's fetch agent into reset state before the underlying ORB
DMA is unmapped and the ->done handler is called.  It is highly unlikely
but the target could access that ORB right before sbp2 sends the reset
request.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Index: linux/drivers/ieee1394/sbp2.c
===================================================================
--- linux.orig/drivers/ieee1394/sbp2.c	2006-09-08 20:07:44.000000000 +0200
+++ linux/drivers/ieee1394/sbp2.c	2006-09-11 20:00:24.000000000 +0200
@@ -2560,11 +2560,9 @@ static int sbp2scsi_abort(struct scsi_cm
 	scsi_print_command(SCpnt);
 
 	if (sbp2util_node_is_available(scsi_id)) {
+		sbp2_agent_reset(scsi_id, 1);
 
-		/*
-		 * Right now, just return any matching command structures
-		 * to the free pool.
-		 */
+		/* Return a matching command structure to the free pool. */
 		spin_lock_irqsave(&scsi_id->sbp2_command_orb_lock, flags);
 		command = sbp2util_find_command_for_SCpnt(scsi_id, SCpnt);
 		if (command) {
@@ -2585,10 +2583,6 @@ static int sbp2scsi_abort(struct scsi_cm
 		}
 		spin_unlock_irqrestore(&scsi_id->sbp2_command_orb_lock,
flags);
 
-		/*
-		 * Initiate a fetch agent reset.
-		 */
-		sbp2_agent_reset(scsi_id, 1);
 		sbp2scsi_complete_all_commands(scsi_id, DID_BUS_BUSY);
 	}
 



-------------------------------------------------------------------------
Using Tomcat but need to do more? Need to support web services, security?
Get stuff done quickly with pre-integrated technology to make your job
easier
Download IBM WebSphere Application Server v.1.0.1 based on Apache Geronimo
http://sel.as-us.falkag.net/sel?cmd=lnk&kid=120709&bid=263057&dat=121642
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel




