Message-ID: <42641E25.20505@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] firmware version
References: <20050405173848.GU1111@conscoop.ottawa.on.ca> <4252FB57.90909@joow.be> <20050413201704.GC1111@conscoop.ottawa.on.ca>
In-Reply-To: <20050413201704.GC1111@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 18 13:52:22 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: freebob-devel@lists.sourceforge.net, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This seems to solve the problem.

Jody McIntyre wrote:

>Pieter,
>
>Please try this patch and let me know if it fixes the problem.  I've
>tested it with legacy- and non-legacy ISO receive (including
>test-freebob-iso) and it works for me.  Note that running legacy ISO
>receives with verbose debugging on is a fairly bad idea because every
>ISO packet hits dmesg.
>
>
>
>Fix non-legacy multichannel ISO receive, broken by Parag Wardukar's
>allocation fix.  Multichannel ISO receive still sucks; it should be possible
>to use both legacy and non-legacy modes at the same time, but with this
>patch, things are no worse than they were in 2.6.11 and allocation is
>still done at the correct time.
>
>Signed-off-by: Jody McIntyre <scjody@steamballoon.com>
>
>Index: 1394-dev/drivers/ieee1394/ohci1394.c
>===================================================================
>--- 1394-dev.orig/drivers/ieee1394/ohci1394.c	2005-04-11 11:19:26.000000000 -0400
>+++ 1394-dev/drivers/ieee1394/ohci1394.c	2005-04-13 15:55:11.000000000 -0400
>@@ -539,10 +539,8 @@ static void ohci_initialize(struct ti_oh
> 	initialize_dma_trm_ctx(&ohci->at_req_context);
> 	initialize_dma_trm_ctx(&ohci->at_resp_context);
> 	
>-	/* Initialize IR Legacy DMA */
>+	/* Initialize IR Legacy DMA channel mask */
> 	ohci->ir_legacy_channels = 0;
>-	initialize_dma_rcv_ctx(&ohci->ir_legacy_context, 1);
>-	DBGMSG("ISO receive legacy context activated");
> 
> 	/*
> 	 * Accept AT requests from all nodes. This probably
>@@ -1032,6 +1030,8 @@ static int ohci_devctl(struct hpsb_host 
> 	case ISO_LISTEN_CHANNEL:
>         {
> 		u64 mask;
>+		struct dma_rcv_ctx *d = &ohci->ir_legacy_context;
>+		int ir_legacy_active;
> 
> 		if (arg<0 || arg>63) {
> 			PRINT(KERN_ERR,
>@@ -1052,9 +1052,37 @@ static int ohci_devctl(struct hpsb_host 
> 			return -EFAULT;
> 		}
> 
>+		ir_legacy_active = ohci->ir_legacy_channels;
>+
> 		ohci->ISO_channel_usage |= mask;
> 		ohci->ir_legacy_channels |= mask;
> 
>+                spin_unlock_irqrestore(&ohci->IR_channel_lock, flags);
>+
>+		if (!ir_legacy_active) {
>+			if (ohci1394_register_iso_tasklet(ohci,
>+					  &ohci->ir_legacy_tasklet) < 0) {
>+				PRINT(KERN_ERR, "No IR DMA context available");
>+				return -EBUSY;
>+			}
>+
>+			/* the IR context can be assigned to any DMA context
>+			 * by ohci1394_register_iso_tasklet */
>+			d->ctx = ohci->ir_legacy_tasklet.context;
>+			d->ctrlSet = OHCI1394_IsoRcvContextControlSet +
>+				32*d->ctx;
>+			d->ctrlClear = OHCI1394_IsoRcvContextControlClear +
>+				32*d->ctx;
>+			d->cmdPtr = OHCI1394_IsoRcvCommandPtr + 32*d->ctx;
>+			d->ctxtMatch = OHCI1394_IsoRcvContextMatch + 32*d->ctx;
>+
>+			initialize_dma_rcv_ctx(&ohci->ir_legacy_context, 1);
>+
>+			PRINT(KERN_ERR, "IR legacy activated");
>+		}
>+
>+                spin_lock_irqsave(&ohci->IR_channel_lock, flags);
>+
> 		if (arg>31)
> 			reg_write(ohci, OHCI1394_IRMultiChanMaskHiSet,
> 				  1<<(arg-32));
>@@ -1101,6 +1129,12 @@ static int ohci_devctl(struct hpsb_host 
> 
>                 spin_unlock_irqrestore(&ohci->IR_channel_lock, flags);
>                 DBGMSG("Listening disabled on channel %d", arg);
>+
>+		if (ohci->ir_legacy_channels == 0) {
>+			stop_dma_rcv_ctx(&ohci->ir_legacy_context);
>+			DBGMSG("ISO legacy receive context stopped");
>+		}
>+
>                 break;
>         }
> 	default:
>@@ -1270,8 +1304,10 @@ static int ohci_iso_recv_init(struct hps
> 				                       OHCI_ISO_RECEIVE,
> 				  ohci_iso_recv_task, (unsigned long) iso);
> 
>-	if (ohci1394_register_iso_tasklet(recv->ohci, &recv->task) < 0)
>+	if (ohci1394_register_iso_tasklet(recv->ohci, &recv->task) < 0) {
>+		ret = -EBUSY;
> 		goto err;
>+	}
> 
> 	recv->task_active = 1;
> 
>@@ -1896,8 +1932,10 @@ static int ohci_iso_xmit_init(struct hps
> 	ohci1394_init_iso_tasklet(&xmit->task, OHCI_ISO_TRANSMIT,
> 				  ohci_iso_xmit_task, (unsigned long) iso);
> 
>-	if (ohci1394_register_iso_tasklet(xmit->ohci, &xmit->task) < 0)
>+	if (ohci1394_register_iso_tasklet(xmit->ohci, &xmit->task) < 0) {
>+		ret = -EBUSY;
> 		goto err;
>+	}
> 
> 	xmit->task_active = 1;
> 
>@@ -2999,20 +3037,6 @@ alloc_dma_rcv_ctx(struct ti_ohci *ohci, 
> 		ohci1394_init_iso_tasklet(&ohci->ir_legacy_tasklet,
> 					  OHCI_ISO_MULTICHANNEL_RECEIVE,
> 					  dma_rcv_tasklet, (unsigned long) d);
>-		if (ohci1394_register_iso_tasklet(ohci,
>-						  &ohci->ir_legacy_tasklet) < 0) {
>-			PRINT(KERN_ERR, "No IR DMA context available");
>-			free_dma_rcv_ctx(d);
>-			return -EBUSY;
>-		}
>-
>-		/* the IR context can be assigned to any DMA context
>-		 * by ohci1394_register_iso_tasklet */
>-		d->ctx = ohci->ir_legacy_tasklet.context;
>-		d->ctrlSet = OHCI1394_IsoRcvContextControlSet + 32*d->ctx;
>-		d->ctrlClear = OHCI1394_IsoRcvContextControlClear + 32*d->ctx;
>-		d->cmdPtr = OHCI1394_IsoRcvCommandPtr + 32*d->ctx;
>-		d->ctxtMatch = OHCI1394_IsoRcvContextMatch + 32*d->ctx;
> 	} else {
> 		d->ctrlSet = context_base + OHCI1394_ContextControlSet;
> 		d->ctrlClear = context_base + OHCI1394_ContextControlClear;
>@@ -3413,7 +3437,6 @@ static void ohci1394_pci_remove(struct p
> 
> 	switch (ohci->init_state) {
> 	case OHCI_INIT_DONE:
>-		stop_dma_rcv_ctx(&ohci->ir_legacy_context);
> 		hpsb_remove_host(ohci->host);
> 
> 		/* Clear out BUS Options */
>
>  
>




