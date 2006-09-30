Date: Sat, 30 Sep 2006 10:17:40 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: ohci1394: steps to implement suspend/resume
In-Reply-To: <451642C9.7020104@s5r6.in-berlin.de>
Message-ID: <tkrat.2dcc9b2631b788fe@s5r6.in-berlin.de>
References: <20060627200745.771284000@localhost>
	<20060627201539.350588000@localhost>
	<44A1AC3D.6080801@s5r6.in-berlin.de>
	<Pine.LNX.4.64.0608250010080.29016@jbgna.fhfr.qr>
	<Pine.LNX.4.64.0609061417580.32750@ffii.org>
	<451642C9.7020104@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote on 2006-09-24:
>> +	/* The following lines are copied from ohci1394_pci_probe(): */
> ...
>> +	/* Now enable LPS, which we need in order to start accessing
>> +	 * most of the registers.  In fact, on some cards (ALI M5251),
>> +	 * accessing registers in the SClk domain without LPS enabled
>> +	 * will lock up the machine.  Wait 50msec to make sure we have
>> +	 * full link enabled.  */
>> +	reg_write(ohci, OHCI1394_HCControlSet, OHCI1394_HCControl_LPS);
>> +
>> +	/* Disable and clear interrupts */
>> +	reg_write(ohci, OHCI1394_IntEventClear, 0xffffffff);
>> +	reg_write(ohci, OHCI1394_IntMaskClear, 0xffffffff);
>> +
>> +	mdelay(50);
>> +
>> +	ohci_initialize(ohci);
> ...
> 
> A side note about this mdelay from ohci1394_pci_probe:
> 
> I wonder if this is really an issue with some cards like stated in the
> comment --- or rather a general issue with PCI write posting. reg_write
> is a writel, and writels may be arbitrarily delayed (IOW posted) for
> better system performance.
> 
> On the other hand, the first thing that ohci_initialize does (in the
> current driver, maybe not when the mdelay was added; I will search the
> SVN commits) is a reg_read at OHCI1394_BusOptions. I presume this is
> located in the same MMIO area as OHCI1394_HCControlSet, therefore it
> should flush the possible posted write to OHCI1394_HCControlSet.
> 
> IMO the right thing to do is either
> 
> 	reg_read(ohci, OHCI1394_HCControlSet);
> 	mdelay(50);
> 
> which would be safer than the current code, or only
> 
> 	reg_read(ohci, OHCI1394_HCControlSet);
> 
> alone which _may_ be more correct than the current code. I will look
> into that later. It's not directly related to the suspend/resume
> implementation.


I looked into the SVN history now:

 - Commit 126 added two mdelay(100), one before and one after the write
   which enabled LPS. There was no flushing read immediately after this
   write.

 - Commit 250 deleted the first mdelay and replaced the second one by an
   mdelay(2) within a loop that reads from LinkControlSet. So here we
   got a read that would have eliminated a write-posting related bug.

 - Commit 322 reverted the mdelay-loop to a single mdelay(50) --- the
   one that is still in the current code. The commit log's comment
   indicates that the loop wasn't working for everybody. There was a
   reg_write to NodeID right after that, no flushing reg_read.

 - Commit 371 moved the enabling of LPS together with its delay to a
   different place. There was a reg_write to IsoRecvIntMaskSet right
   after that, and only then a flushing reg_read (in get_nb_iso_ctx).

 - Commit 496 added the reference to ALI M5251 to the comment.

Conclusion: According to the log of commit 322, the 50ms delay is indeed
necessary, even with the flushing read in the previous code. None of the
commits except commit 250 flushed the possibly posted writes, but this
doesn't prove it would be OK not to flush.


Here are the commits. I am citing only the relevant portions.

------------------------------------------------------------------------
r126 | rougeaux | 2000-04-22 15:34:46 +0200 (Sat, 22 Apr 2000) | 6 lines

Added suggestions by James Goodwin <jamesg@Filanet.com>
. delays during initialization
. re-trigger bus reset if error in self-id packets
. posted write handling (temporary).
. enable physical dma reception upon completion of bus reset

------------------------------------------------------------------------

 trunk/ohci1394.c |   99 +++++++++++++++++++++++++++++++++++++++++++++--
 trunk/ohci1394.h |    2 
 2 files changed, 98 insertions(+), 3 deletions(-)

[...]
@@ -961,15 +980,34 @@
 
 	spin_lock_init(&ohci->phy_reg_lock);
   
+	/*
+	 * Tip by James Goodwin <jamesg@Filanet.com>:
+	 * We need to add delays after the soft reset, setting LPS, and
+	 * enabling our link. This might fixes the self-id reception 
+	 * problem at initialization.
+	 */ 
+
 	/* Soft reset */
 	if ((retval=ohci_soft_reset(ohci))<0) return retval;
+
+	/* 
+	 *Delay aftger soft reset to make sure everything has settled
+	 * down (sanity)
+	 */
+	mdelay(100);    
   
+	/* Set Link Power Status (LPS) */
+	reg_write(ohci, OHCI1394_HCControlSet, 0x00080000);
+
+	/*
+	 * Delay after setting LPS in order to make sure link/phy
+	 * communication is established
+	 */
+	mdelay(100);   
+
 	/* Set the bus number */
 	reg_write(ohci, OHCI1394_NodeID, 0x0000ffc0);
 
-	/* Set Link Power Status (LPS) */
-	reg_write(ohci, OHCI1394_HCControlSet, 0x00080000);
-
 	/* Enable posted writes */
 	reg_write(ohci, OHCI1394_HCControlSet, 0x00040000);
[...] 


------------------------------------------------------------------------
r250 | aeb | 2001-08-06 08:54:10 +0200 (Mon, 06 Aug 2001) | 2 lines

Moving bcollins branch to main trunk.

------------------------------------------------------------------------

 trunk/Config.in               |   24 
 trunk/Makefile                |   15 
 trunk/aic5800.c               |  902 -------------
 trunk/aic5800.h               |  292 ----
 trunk/csr.c                   |   20 
 trunk/guid.c                  |  237 ---
 trunk/guid.h                  |   54 
 trunk/highlevel.c             |   42 
 trunk/highlevel.h             |    9 
 trunk/hosts.c                 |   80 -
 trunk/hosts.h                 |   14 
 trunk/ieee1394_core.c         |  110 -
 trunk/ieee1394_core.h         |   13 
 trunk/ieee1394_syms.c         |   19 
 trunk/ieee1394_transactions.c |  114 +
 trunk/ieee1394_transactions.h |    8 
 trunk/ieee1394_types.h        |    3 
 trunk/linux22compat.h         |  232 +++
 trunk/nodemgr.c               |  623 +++++++++
 trunk/nodemgr.h               |  107 +
 trunk/ohci1394.c              | 2215 +++++++++++++++-------------------
 trunk/ohci1394.h              |   59 
 trunk/pcilynx.c               |  145 +-
 trunk/pcilynx.h               |    8 
 trunk/raw1394.c               |  106 -
 trunk/sbp2.c                  |  850 +++++++------
 trunk/sbp2.h                  |   94 -
 trunk/video1394.c             |  405 ++++--
 trunk/video1394.h             |    1 
 29 files changed, 3189 insertions(+), 3612 deletions(-)

[...]
 static int ohci_initialize(struct hpsb_host *host)
 {
 	struct ti_ohci *ohci=host->hostdata;
 	int retval, i;
+	quadlet_t buf;
 
 	spin_lock_init(&ohci->phy_reg_lock);
+	spin_lock_init(&ohci->event_lock);
   
-	/*
-	 * Tip by James Goodwin <jamesg@Filanet.com>:
-	 * We need to add delays after the soft reset, setting LPS, and
-	 * enabling our link. This might fixes the self-id reception 
-	 * problem at initialization.
-	 */ 
-
 	/* Soft reset */
-	if ((retval=ohci_soft_reset(ohci))<0) return retval;
+	if ((retval = ohci_soft_reset(ohci)) < 0)
+		return retval;
 
-	/* 
-	 * Delay after soft reset to make sure everything has settled
-	 * down (sanity)
-	 */
-	mdelay(100);    
-  
+	/* Put some defaults to these undefined bus options */
+	buf = reg_read(ohci, OHCI1394_BusOptions);
+	buf |=  0x60000000; /* Enable CMC and ISC */
+	buf &= ~0x00ff0000; /* XXX: Set cyc_clk_acc to zero for now */
+	buf &= ~0x98000000; /* Disable PMC, IRMC and BMC */
+	reg_write(ohci, OHCI1394_BusOptions, buf);
+
 	/* Set Link Power Status (LPS) */
 	reg_write(ohci, OHCI1394_HCControlSet, 0x00080000);
 
-	/*
-	 * Delay after setting LPS in order to make sure link/phy
-	 * communication is established
-	 */
-	mdelay(100);   
+	/* After enabling LPS, we need to wait for the connection
+	 * between phy and link to be established.  This should be
+	 * signaled by the LPS bit becoming 1, but this happens
+	 * immediately.  Instead we wait for reads from LinkControl to
+	 * give a valid result, i.e. not 0xffffffff. */
+	while (reg_read(ohci, OHCI1394_LinkControlSet) == 0xffffffff) {
+		DBGMSG(ohci->id, "waiting for phy-link connection");
+		mdelay(2);
+	}
 
 	/* Set the bus number */
 	reg_write(ohci, OHCI1394_NodeID, 0x0000ffc0);
[...]


------------------------------------------------------------------------
r322 | hogsberg | 2001-11-08 02:22:03 +0100 (Thu, 08 Nov 2001) | 4 lines

Revert delay after LPS to simple (but working) mdelay.
Remove ipv4 and ipv6 entries from ohci config rom.
Skip over local node in nodemgr probe code.

------------------------------------------------------------------------

 trunk/ieee1394_core.c |    2 -
 trunk/nodemgr.c       |    2 -
 trunk/ohci1394.c      |   53 +++---------------------------------------
 3 files changed, 6 insertions(+), 51 deletions(-)

[...]
@@ -516,12 +516,9 @@
 	/* After enabling LPS, we need to wait for the connection
 	 * between phy and link to be established.  This should be
 	 * signaled by the LPS bit becoming 1, but this happens
-	 * immediately.  Instead we wait for reads from LinkControl to
-	 * give a valid result, i.e. not 0xffffffff. */
-	while (reg_read(ohci, OHCI1394_LinkControlSet) == 0xffffffff) {
-		DBGMSG(ohci->id, "waiting for phy-link connection");
-		mdelay(2);
-	}
+	 * immediately.  There seems to be no consistent way to wait
+	 * for this, but 50ms seems to be enough. */
+	mdelay(50);
 
 	/* Set the bus number */
 	reg_write(ohci, OHCI1394_NodeID, 0x0000ffc0);
[...]


------------------------------------------------------------------------
r371 | bencollins | 2002-01-18 21:35:46 +0100 (Fri, 18 Jan 2002) | 2 lines

Enable LPS in ohci_soft_reset() and call this right after we map the ohci registers.

------------------------------------------------------------------------

 trunk/ohci1394.c |   28 +++++++++++++---------------
 1 files changed, 13 insertions(+), 15 deletions(-)

Index: trunk/ohci1394.c
===================================================================
--- trunk/ohci1394.c	(revision 370)
+++ trunk/ohci1394.c	(revision 371)
@@ -161,7 +161,7 @@
 printk(level "%s_%d: " fmt "\n" , OHCI1394_DRIVER_NAME, card , ## args)
 
 static char version[] __devinitdata =
-	"$Revision: 1.90 $ Ben Collins <bcollins@debian.org>";
+	"$Revision: 1.91 $ Ben Collins <bcollins@debian.org>";
 
 /* Module Parameters */
 MODULE_PARM(attempt_root,"i");
@@ -365,6 +365,12 @@
 		mdelay(1);
 	}
 
+	/* Now reenable LPS, since that's usually what we want after a
+	 * softreset anyway. Wait 50msec to make sure we have full link
+	 * enabled.  */
+	reg_write(ohci, OHCI1394_HCControlSet, 0x00080000);
+	mdelay(50);
+
 	DBGMSG (ohci->id, "Soft reset finished");
 }
 
@@ -487,9 +493,6 @@
 	spin_lock_init(&ohci->phy_reg_lock);
 	spin_lock_init(&ohci->event_lock);
   
-	/* Soft reset */
-	ohci_soft_reset(ohci);
-
 	/* Put some defaults to these undefined bus options */
 	buf = reg_read(ohci, OHCI1394_BusOptions);
 	buf |=  0x60000000; /* Enable CMC and ISC */
@@ -497,16 +500,6 @@
 	buf &= ~0x98000000; /* Disable PMC, IRMC and BMC */
 	reg_write(ohci, OHCI1394_BusOptions, buf);
 
-	/* Set Link Power Status (LPS) */
-	reg_write(ohci, OHCI1394_HCControlSet, 0x00080000);
-
-	/* After enabling LPS, we need to wait for the connection
-	 * between phy and link to be established.  This should be
-	 * signaled by the LPS bit becoming 1, but this happens
-	 * immediately.  There seems to be no consistent way to wait
-	 * for this, but 50ms seems to be enough. */
-	mdelay(50);
-
 	/* Set the bus number */
 	reg_write(ohci, OHCI1394_NodeID, 0x0000ffc0);
 
@@ -2090,9 +2083,14 @@
 
 	DBGMSG(ohci->id, "Remapped memory spaces reg 0x%p", ohci->registers);
 
+
+	/* Start off with a softreset, to clear everything to a sane
+	 * state.  This will also set Link Power State (LPS), which we
+	 * need in order to start accessing most of the registers.  */
+	ohci_soft_reset(ohci);
+
 	/* determinte the number of available IR and IT contexts right away,
 	   because they need to be known for alloc_dma_*_ctx() */
-	
 	ohci->nb_iso_rcv_ctx = 
 		get_nb_iso_ctx(ohci, OHCI1394_IsoRecvIntMaskSet);
 	DBGMSG(ohci->id, "%d iso receive contexts available",


------------------------------------------------------------------------
r496 | hogsberg | 2002-05-28 10:15:23 +0200 (Tue, 28 May 2002) | 1 line

Rework initialization to explicitly track progress using state variable.
------------------------------------------------------------------------

 trunk/ohci1394.c |  204 +++++++++++++++++++++--------------------------
 trunk/ohci1394.h |   11 ++
 2 files changed, 105 insertions(+), 110 deletions(-)

Index: trunk/ohci1394.c
===================================================================
--- trunk/ohci1394.c	(revision 495)
+++ trunk/ohci1394.c	(revision 496)
@@ -360,13 +360,6 @@
 			break;
 		mdelay(1);
 	}
-
-	/* Now reenable LPS, since that's usually what we want after a
-	 * softreset anyway. Wait 50msec to make sure we have full link
-	 * enabled.  */
-	reg_write(ohci, OHCI1394_HCControlSet, 0x00080000);
-	mdelay(50);
-
 	DBGMSG (ohci->id, "Soft reset finished");
 }
 
@@ -485,6 +478,34 @@
 {
 	quadlet_t buf;
 
+	/* Start off with a soft reset, to clear everything to a sane
+	 * state. */
+	ohci_soft_reset(ohci);
+
+	/* Now enable LPS, which we need in order to start accessing
+	 * most of the registers.  In fact, on some cards (ALI M5251),
+	 * accessing registers in the SClk domain without LPS enabled
+	 * will lock up the machine.  Wait 50msec to make sure we have
+	 * full link enabled.  */
+	reg_write(ohci, OHCI1394_HCControlSet, 0x00080000);
+	mdelay(50);
+
+	/* Determine the number of available IR and IT contexts. */
+	ohci->nb_iso_rcv_ctx =
+		get_nb_iso_ctx(ohci, OHCI1394_IsoRecvIntMaskSet);
[...]

-- 
Stefan Richter
-=====-=-==- =--= ====-
http://arcgraph.de/sr/




