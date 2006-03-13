From: Jean-Baptiste MUR <jeanbaptiste@maunakeatech.com>
Subject: Patch proposal ("cycle too long" problem)
MIME-Version: 1.0
Content-Type: Multipart/Mixed;
  boundary="Boundary-00=_ynbFEqRNyK3Yi4E"
Message-Id: <200603131929.06692.jeanbaptiste@maunakeatech.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 13 10:30:02 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--Boundary-00=_ynbFEqRNyK3Yi4E
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello everyone,

Sorry for my (bad) english.

I am developing a library based on libdc1394 to manage a firewire imaging 
hardware (some sort of microscope) and I had some problem with isochronous 
receive. 
Sometimes, the software hungs on the data received request function 
(dc1394_dma_capture for those who know the library). After some 
investigation, I saw that the PC stops sending the "cycle start" packet when 
the problem happens. After more investigation, I discovered that the "cycle 
master" bit of the OHCI interface was reseted due to a "cycle too long" event 
causing then the stop of the emission of the cycle start packet.
I have tried to know why this (cycle too long) event occures and I really 
don't know. 
To correct the problem I have done a small patch which modifies the 
"ohci1394.c" file to manage the "cycle too long" interrupt and then re-enable 
the the "cycle master" bit when this event occures. It works very well on my 
PC and on those of my colleagues and so I would like to share.
I don't think (but I can be mistaken) that this modification will introduce 
some problem in the ieee1394 family driver, because it only adds management 
of a feature which was not managed before (the cycle too long interrupt was 
not activated). 
I have never proposed some patch to community before (some sort of first time 
experience ;-) ), so I don't really know how to do this ...

I hope this will help somehow.

Bye

-- 
Jean-Baptiste MUR


#############Patch begin
--- linux_non_patched/drivers/ieee1394/ohci1394.c	2006-02-16 
15:43:49.000000000 +0100
+++ linux/drivers/ieee1394/ohci1394.c	2006-02-16 14:38:41.000000000 +0100
@@ -575,6 +575,7 @@
 		  OHCI1394_reqTxComplete |
 		  OHCI1394_isochRx |
 		  OHCI1394_isochTx |
+		  OHCI1394_cycleTooLong |
 		  OHCI1394_cycleInconsistent);
 
 	/* Enable link */
@@ -2329,6 +2330,16 @@
 
 	DBGMSG("IntEvent: %08x", event);
 
+	if (event & OHCI1394_cycleTooLong) {
+		DBGMSG("OHCI1394_cycleTooLong");
+		/* If this event occurs, the host stops sending cycle start 
+		 * packets because the "cycle master" bit of the "link control" 
+		 * register was reseted. We try to reactivate the "cycle master" bit. */
+		reg_write(ohci, OHCI1394_LinkControlSet, OHCI1394_LinkControl_CycleMaster);
+
+		event &= ~OHCI1394_cycleTooLong;
+	}
+
 	if (event & OHCI1394_unrecoverableError) {
 		int ctx;
 		PRINT(KERN_ERR, "Unrecoverable error!");

#############Patch end



--Boundary-00=_ynbFEqRNyK3Yi4E
Content-Type: text/x-diff;
  charset="iso-8859-1";
  name="IEEE1394_cycleTooLong.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
	filename="IEEE1394_cycleTooLong.patch"

--- linux_non_patched/drivers/ieee1394/ohci1394.c	2006-02-16 15:43:49.000000000 +0100
+++ linux/drivers/ieee1394/ohci1394.c	2006-02-16 14:38:41.000000000 +0100
@@ -575,6 +575,7 @@
 		  OHCI1394_reqTxComplete |
 		  OHCI1394_isochRx |
 		  OHCI1394_isochTx |
+		  OHCI1394_cycleTooLong |
 		  OHCI1394_cycleInconsistent);
 
 	/* Enable link */
@@ -2329,6 +2330,16 @@
 
 	DBGMSG("IntEvent: %08x", event);
 
+	if (event & OHCI1394_cycleTooLong) {
+		DBGMSG("OHCI1394_cycleTooLong");
+		/* If this event occurs, the host stops sending cycle start 
+		 * packets because the "cycle master" bit of the "link control" 
+		 * register was reseted. We try to reactivate the "cycle master" bit. */
+		reg_write(ohci, OHCI1394_LinkControlSet, OHCI1394_LinkControl_CycleMaster);
+
+		event &= ~OHCI1394_cycleTooLong;
+	}
+
 	if (event & OHCI1394_unrecoverableError) {
 		int ctx;
 		PRINT(KERN_ERR, "Unrecoverable error!");

--Boundary-00=_ynbFEqRNyK3Yi4E--



