From: Ben Collins <bcollins@debian.org>
Subject: Re: Call for patches
Message-ID: <20040405210926.GA1466@phunnypharm.org>
References: <20040405201350.24104.qmail@web80508.mail.yahoo.com>
Mime-Version: 1.0
In-Reply-To: <20040405201350.24104.qmail@web80508.mail.yahoo.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr  5 14:23:00 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dmitry Torokhov <dtor_core@ameritech.net>
Cc: linux1394-devel@lists.sourceforge.net

> Because hpsb_packet_sent is asynchronous - it's a response from the
> hardware that packet has been sent to a device and it is executed in IRQ
> context (tasklet actually). Sequence:
> 
> Driver code(Sbp2) -> hpsb_send_packet -> device's transmit code
> ....
> device accepts packet (IRQ context) -> dma_trm_tasklet ->hpsb_packet_sent
> 
> Now, if send failed or something else happened (so it's not pending) we
> need to free resources so we schedule packet for completion. We don't
> expect a response, we just need to do cleanup. The original thread that
> called hpsb_send_packet does not have to wait so it may be long gone off
> to do some other task.

So we've hit our old problem that was supposed to be fixed by all this
weird code.

This patch should fix it, until I figure out something better. I want to
clean this up correctly one and for all.

Index: ohci1394.c
===================================================================
--- ohci1394.c	(revision 1198)
+++ ohci1394.c	(working copy)
@@ -2410,7 +2410,8 @@
 			ohci1394_stop_context(ohci, d->ctrlClear,
 					      "reqTxComplete");
 		else
-			tasklet_schedule(&d->task);
+			dma_trm_tasklet((unsigned long d));
+			//tasklet_schedule(&d->task);
 		event &= ~OHCI1394_reqTxComplete;
 	}
 	if (event & OHCI1394_respTxComplete) {

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



