From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH update] ieee1394/ohci1394: CycleTooLong interrupt management
In-Reply-To: <200603231015.29960.jeanbaptiste@maunakeatech.com>
Message-ID: <tkrat.6df614e473687bd3@s5r6.in-berlin.de>
References: <200603171437.57519.jeanbaptiste@maunakeatech.com>
 <tkrat.6f7cb1ffe1d70bc4@s5r6.in-berlin.de>
 <200603231015.29960.jeanbaptiste@maunakeatech.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May 12 12:23:24 2006
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net, Jean-Baptiste MUR <jeanbaptiste@maunakeatech.com>

ieee1394/ohci1394: CycleTooLong interrupt management

This patch modifies the ohci1394.c file to enable and manage the "cycle too 
long" interrupt. 
If this interrupt occurs, the "LinkControl.CycleMaster" bit of the host 
controller is reseted. This implies, that the host controller does not send 
"cycle start" packet anymore freezing then the isochronous communication. 
The management of the interrupt added by the patch is that when the interrupt 
occurs, the OHCI irq handler prints a kernel log warning and then sets the 
"LinkControl.CycleMaster" bit again resuming the isochronous communication.

Signed-off-by: Jean-Baptiste Mur <jeanbaptiste@maunakeatech.com>
Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
first posted on 2006-03-17,
trivial whitespace updates on 2006-03-23 and 2006-05-12

Index: linux-2.6.17-rc3-mm1/drivers/ieee1394/ohci1394.c
===================================================================
--- linux-2.6.17-rc3-mm1.orig/drivers/ieee1394/ohci1394.c	2006-05-12 19:24:08.000000000 +0200
+++ linux-2.6.17-rc3-mm1/drivers/ieee1394/ohci1394.c	2006-05-12 19:27:39.000000000 +0200
@@ -580,6 +580,7 @@ static void ohci_initialize(struct ti_oh
 		  OHCI1394_isochRx |
 		  OHCI1394_isochTx |
 		  OHCI1394_postedWriteErr |
+		  OHCI1394_cycleTooLong |
 		  OHCI1394_cycleInconsistent);
 
 	/* Enable link */
@@ -2386,6 +2387,15 @@ static irqreturn_t ohci_irq_handler(int 
 		PRINT(KERN_ERR, "physical posted write error");
 		/* no recovery strategy yet, had to involve protocol drivers */
 	}
+	if (event & OHCI1394_cycleTooLong) {
+		if(printk_ratelimit())
+			PRINT(KERN_WARNING, "isochronous cycle too long");
+		else
+			DBGMSG("OHCI1394_cycleTooLong");
+		reg_write(ohci, OHCI1394_LinkControlSet,
+			  OHCI1394_LinkControl_CycleMaster);
+		event &= ~OHCI1394_cycleTooLong;
+	}
 	if (event & OHCI1394_cycleInconsistent) {
 		/* We subscribe to the cycleInconsistent event only to
 		 * clear the corresponding event bit... otherwise,





