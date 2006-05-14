Message-ID: <4467339C.6040304@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ieee1394 system problem
References: <20060502025141.11218.qmail@web32814.mail.mud.yahoo.com> <445A412F.5070208@s5r6.in-berlin.de>
In-Reply-To: <445A412F.5070208@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May 14 06:46:23 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Kevin Ruml <k_ruml@yahoo.com>, Michael Elbaum <Michael.Elbaum@weizmann.ac.il>

[ card not working anymore since Linux 2.4.21
   http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=246897 ]
[ perhaps related: http://bugzilla.kernel.org/show_bug.cgi?id=4172 ]

I wrote on 2006-05-04:
> The card is indeed an older version (VIA VT6306 rev 43) and may be 
> buggy. The VT6306 is very common though and should work under Linux like 
> all OHCI host controllers.
...
> I will have a look at the diff from 2.4.20 to 2.4.21 at the weekend.
> Similar reports to yours have been posted in the past,

(The trick is not to say _which_ weekend.)

Well, alas the diff between 2.4.20 and 2.4.21 is quite big, but I should
have expected that:

  Makefile                |    4
  amdtp.c                 |   96 -
  amdtp.h                 |    9
  cmp.c                   |   88 -
  csr.c                   |  302 ++++
  csr.h                   |    7
  dma.c                   |  236 +++
  dma.h                   |   84 +
  dv1394-private.h        |   58
  dv1394.c                |  908 ++++++--------
  dv1394.h                |    1
  eth1394.c               |  357 ++++-
  eth1394.h               |   14
  highlevel.c             |  357 ++++-
  highlevel.h             |   83 -
  hosts.c                 |   97 -
  hosts.h                 |   91 +
  ieee1394-ioctl.h        |  105 +
  ieee1394.h              |   14
  ieee1394_core.c         |  394 ++++--
  ieee1394_core.h         |   18
  ieee1394_hotplug.h      |   10
  ieee1394_transactions.c |  562 ++++-----
  ieee1394_transactions.h |   58
  ieee1394_types.h        |   74 -
  iso.c                   |  439 +++++++
  iso.h                   |  184 +++
  nodemgr.c               |  522 +++++---
  nodemgr.h               |   26
  ohci1394.c              | 2075 +++++++++++++++++++++++++++-------
  ohci1394.h              |   70 -
  pcilynx.c               |  380 ++++--
  pcilynx.h               |   21
  raw1394-private.h       |   78 +
  raw1394.c               | 1890 +++++++++++++++++++++++++++---
  raw1394.h               |  174 +-
  sbp2.c                  | 1142 ++++++++----------
  sbp2.h                  |  208 +--
  video1394.c             |  470 ++-----
  video1394.h             |    2
  40 files changed, 8275 insertions(+), 3433 deletions(-)

I uploaded the diff of each driver to
http://me.in-berlin.de/~s5r6/linux1394/work-in-progress/incr-2.4.20-21/.

A big chunk of the changes --- and most of the changes in ohci1394 in
particular --- are caused by the addition of the rawiso programming
interface. Alas the sheer number of changes makes it difficult to
identify what could lead to the reported problems, which I suspect are
related to how ohci1394 is setting up the controller. Perhaps some of
the following chunks from ohci1394.c's diff are significant:

@@ -518,12 +551,6 @@ static void ohci_initialize(struct ti_oh
  	/* Don't accept phy packets into AR request context */
  	reg_write(ohci, OHCI1394_LinkControlClear, 0x00000400);

-	/* Set bufferFill, isochHeader, multichannel for IR context */
-	reg_write(ohci, OHCI1394_IsoRcvContextControlSet, 0xd0000000);
-			
-	/* Set the context match register to match on all tags */
-	reg_write(ohci, OHCI1394_IsoRcvContextMatch, 0xf0000000);
-
  	/* Clear the interrupt mask */
  	reg_write(ohci, OHCI1394_IsoRecvIntMaskClear, 0xffffffff);
  	reg_write(ohci, OHCI1394_IsoRecvIntEventClear, 0xffffffff);
@@ -532,10 +559,6 @@ static void ohci_initialize(struct ti_oh
  	reg_write(ohci, OHCI1394_IsoXmitIntMaskClear, 0xffffffff);
  	reg_write(ohci, OHCI1394_IsoXmitIntEventClear, 0xffffffff);

-	/* Clear the multi channel mask high and low registers */
-	reg_write(ohci, OHCI1394_IRMultiChanMaskHiClear, 0xffffffff);
-	reg_write(ohci, OHCI1394_IRMultiChanMaskLoClear, 0xffffffff);
-
  	/* Initialize AR dma */
  	initialize_dma_rcv_ctx(&ohci->ar_req_context, 0);
  	initialize_dma_rcv_ctx(&ohci->ar_resp_context, 0);
@@ -544,19 +567,6 @@ static void ohci_initialize(struct ti_oh
  	initialize_dma_trm_ctx(&ohci->at_req_context);
  	initialize_dma_trm_ctx(&ohci->at_resp_context);

-	/* Initialize IR dma */
-	initialize_dma_rcv_ctx(&ohci->ir_context, 1);
-
-        /* Initialize IT dma */
-        initialize_dma_trm_ctx(&ohci->it_context);
-
-	/* Set up isoRecvIntMask to generate interrupts for context 0
-	   (thanks to Michael Greger for seeing that I forgot this) */
-	reg_write(ohci, OHCI1394_IsoRecvIntMaskSet, 0x00000001);
-
-	/* Set up isoXmitIntMask to generate interrupts for context 0 */
-	reg_write(ohci, OHCI1394_IsoXmitIntMaskSet, 0x00000001);
-
  	/*
  	 * Accept AT requests from all nodes. This probably
  	 * will have to be controlled from the subsystem

I.e. the initialization of some registers was moved to other places, and
generally a dual strategy for rawiso IT/IR contexts and legacy IT/IR
contexts was implemented. I am not familiar with how ohci1394 sets up
the DMA context and it is not an easy read, however I suspect several
registers or at least flags are left uninitialized when the link layer
is activated. Maybe some OHCI chips don't like that.

The handling of selfId reception was also considerably changed:

@@ -1174,74 +2407,61 @@ static void ohci_irq_handler(int irq, vo
  	}
  	if (event & OHCI1394_selfIDComplete) {
  		if (host->in_bus_reset) {
-			node_id = reg_read(ohci, OHCI1394_NodeID);
+			node_id = reg_read(ohci, OHCI1394_NodeID);

-			/* If our nodeid is not valid, give a msec delay
-			 * to let it settle in and try again.  */
  			if (!(node_id & 0x80000000)) {
-				mdelay(1);
-				node_id = reg_read(ohci, OHCI1394_NodeID);

This mdelay() + retry of reg_read() was not replaced. An mdelay() within
the interrupt handler is of course not what we want, and an alternative
implementation won't be trivial.

+				PRINT(KERN_ERR, ohci->id,
+				      "SelfID received, but NodeID invalid "
+				      "(probably new bus reset occurred): %08X",
+				      node_id);
+				goto selfid_not_valid;
  			}

-			if (node_id & 0x80000000) { /* NodeID valid */
-				phyid =  node_id & 0x0000003f;
-				isroot = (node_id & 0x40000000) != 0;
+			phyid =  node_id & 0x0000003f;
+			isroot = (node_id & 0x40000000) != 0;

-				DBGMSG(ohci->id,
-				      "SelfID interrupt received "
-				      "(phyid %d, %s)", phyid,
-				      (isroot ? "root" : "not root"));
+			DBGMSG(ohci->id,
+			      "SelfID interrupt received "
+			      "(phyid %d, %s)", phyid,
+			      (isroot ? "root" : "not root"));
+
+			handle_selfid(ohci, host, phyid, isroot);
+
+			/* Clear the bus reset event and re-enable the
+			 * busReset interrupt.  */
+			spin_lock_irqsave(&ohci->event_lock, flags);
+			reg_write(ohci, OHCI1394_IntEventClear, OHCI1394_busReset);
+			reg_write(ohci, OHCI1394_IntMaskSet, OHCI1394_busReset);
+			spin_unlock_irqrestore(&ohci->event_lock, flags);
+
+			/* Accept Physical requests from all nodes. */
+			reg_write(ohci,OHCI1394_AsReqFilterHiSet, 0xffffffff);
+			reg_write(ohci,OHCI1394_AsReqFilterLoSet, 0xffffffff);

-				handle_selfid(ohci, host,
-					      phyid, isroot);
+			/* Turn on phys dma reception.
+			 *
+			 * TODO: Enable some sort of filtering management.
+			 */
+			if (phys_dma) {
+				reg_write(ohci,OHCI1394_PhyReqFilterHiSet, 0xffffffff);
+				reg_write(ohci,OHCI1394_PhyReqFilterLoSet, 0xffffffff);
+				reg_write(ohci,OHCI1394_PhyUpperBound, 0xffff0000);
  			} else {
-				PRINT(KERN_ERR, ohci->id,
-				      "SelfID interrupt received, but "
-				      "NodeID is not valid: %08X",
-				      node_id);
+				reg_write(ohci,OHCI1394_PhyReqFilterHiSet, 0x00000000);
+				reg_write(ohci,OHCI1394_PhyReqFilterLoSet, 0x00000000);
  			}

-			/* Accept Physical requests from all nodes. */
-			reg_write(ohci,OHCI1394_AsReqFilterHiSet,
-				  0xffffffff);
-			reg_write(ohci,OHCI1394_AsReqFilterLoSet,
-				  0xffffffff);
+			DBGMSG(ohci->id, "PhyReqFilter=%08x%08x\n",
+			       reg_read(ohci,OHCI1394_PhyReqFilterHiSet),
+			       reg_read(ohci,OHCI1394_PhyReqFilterLoSet));
+
+			hpsb_selfid_complete(host, phyid, isroot);
  		} else
  			PRINT(KERN_ERR, ohci->id,
  			      "SelfID received outside of bus reset sequence");

-		/* Finally, we clear the busReset event and reenable
-		 * the busReset interrupt. */
-		spin_lock_irqsave(&ohci->event_lock, flags);
-		reg_write(ohci, OHCI1394_IntEventClear, OHCI1394_busReset);
-		reg_write(ohci, OHCI1394_IntMaskSet, OHCI1394_busReset);
-		spin_unlock_irqrestore(&ohci->event_lock, flags);
-		event &= ~OHCI1394_selfIDComplete;	
-
-		/* Turn on phys dma reception. We should
-		 * probably manage the filtering somehow,
-		 * instead of blindly turning it on.  */
-
-		/*
-		 * CAUTION!
-		 * Some chips (TI TSB43AB22) won't take a value in
-		 * the PhyReqFilter register until after the IntEvent
-		 * is cleared for bus reset, and even then a short
-		 * delay is required.
-		 */
-		if (phys_dma) {
-			mdelay(1);

Ditto. Although the following reg_write() should not affect selfID
reception and IT/IR, the mdelay() has an effect indeed. (In most cases
a negative effect, which is why it's good it was removed...)

-			reg_write(ohci,OHCI1394_PhyReqFilterHiSet,
-				  0xffffffff);
-			reg_write(ohci,OHCI1394_PhyReqFilterLoSet,
-				  0xffffffff);
-			reg_write(ohci,OHCI1394_PhyUpperBound,
-				  0xffff0000);
-		}
-
-		DBGMSG(ohci->id, "PhyReqFilter=%08x%08x\n",
-		       reg_read(ohci,OHCI1394_PhyReqFilterHiSet),
-		       reg_read(ohci,OHCI1394_PhyReqFilterLoSet));
+selfid_not_valid:
+		event &= ~OHCI1394_selfIDComplete;
  	}

  	/* Make sure we handle everything, just in case we accidentally


There may be many other relevant changes in ohci1394 or even ieee1394
which escaped my attention.

Kevin, Michael, I will try to follow up with some experimental patches
against Linux 2.6.16.x for you to test, bringing back some of 2.4.20's
behaviour. Tell me if you want the diffs created against a different
version than Linux 2.6.16.x. I am using only 2.6.16.x here, but at the
moment I have no means to test isochronous reception myself anyway.
-- 
Stefan Richter
-=====-=-==- -=-= -===-
http://arcgraph.de/sr/




