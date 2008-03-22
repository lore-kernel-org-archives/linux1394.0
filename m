Date: Sat, 22 Mar 2008 15:21:59 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: agere fw323 + GOF repeaters regression
In-Reply-To: <20080321144446.GA14710@frolo.macqel>
Message-ID: <tkrat.4799e8f0658b612c@s5r6.in-berlin.de>
References: <47D466A5.9000804@s5r6.in-berlin.de>
	<20080310111133.GA8401@netgate.macqel>
	<20080310113241.GA9998@netgate.macqel>
	<20080310115231.GA10136@netgate.macqel>
	<1205156284.6030.63.camel@spiff>
	<20080310144654.GA11316@netgate.macqel>
	<47D57BD6.9090507@s5r6.in-berlin.de>
	<47D64DB4.4020808@s5r6.in-berlin.de>
	<20080314235829.GA8338@frolo.macqel>
	<20080317184431.GA19110@frolo.macqel>
	<20080321144446.GA14710@frolo.macqel>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@localhost>
Cc: linux1394-devel@lists.sourceforge.net, Damien Douxchamps <ddouxcha@is.naist.jp>

Philippe De Muyter wrote:
> I retested agere fw323 + GOF repeaters + iidc camera support in linux with
> two linux versions : 2.4.21 (suse linux 9.0) and 2.6.24.
> 
> With 2.4.21, that combination worked, with 2.6.24 that does not work anymore :)
> Both tests are with the old stack.
> 
> I added some debug to both drivers, too show the configuration phase of the
> ohci (fw323) chip and discovered that that initialisation sequence has
> changed.  A diff of both initialisation logs follows, and I have attached
> the two logs to this mail.
> 
> Does someone know when and especially why that initialisation sequence has
> been changed ?

It is not quite easy (for me) to dig in the SVN history.
Here is one of the commits which evidently changed the initialization.

------------------------------------------------------------------------
r1160 | bcollins | 2004-02-24 01:54:31 +0100 (Tue, 24 Feb 2004) | 2 lines

Disable cross_bound() check, and add code to try to enable connected ports.

------------------------------------------------------------------------

 trunk/ohci1394.c |   26 +++++++++++++++++++++-----
 trunk/ohci1394.h |   15 +++++++--------
 2 files changed, 28 insertions(+), 13 deletions(-)

Index: trunk/ohci1394.c
===================================================================
--- trunk/ohci1394.c	(revision 1159)
+++ trunk/ohci1394.c	(revision 1160)
@@ -501,6 +501,7 @@
 {
 	char irq_buf[16];
 	quadlet_t buf;
+	int num_ports, i;
 
 	spin_lock_init(&ohci->phy_reg_lock);
 	spin_lock_init(&ohci->event_lock);
@@ -527,10 +528,6 @@
 		  OHCI1394_LinkControl_CycleMaster);
 	set_phy_reg_mask(ohci, 4, 0xc0);
 
-	/* Clear interrupt registers */
-	reg_write(ohci, OHCI1394_IntMaskClear, 0xffffffff);
-	reg_write(ohci, OHCI1394_IntEventClear, 0xffffffff);
-
 	/* Set up self-id dma buffer */
 	reg_write(ohci, OHCI1394_SelfIDBuffer, ohci->selfid_buf_bus);
 
@@ -610,6 +607,19 @@
 	      pci_resource_start(ohci->dev, 0),
 	      pci_resource_start(ohci->dev, 0) + OHCI1394_REGISTER_SIZE - 1,
 	      ohci->max_packet_size);
+
+	/* Check all of our ports to make sure that if anything is
+	 * connected, we enable that port. */
+	num_ports = get_phy_reg(ohci, 2) & 0xf;
+	for (i = 0; i < num_ports; i++) {
+		unsigned int status;
+
+		set_phy_reg(ohci, 7, i);
+		status = get_phy_reg(ohci, 8);
+
+		if (status & 0x20)
+			set_phy_reg(ohci, 8, status & ~1);
+	}
 }
 
 /* 
@@ -690,7 +700,12 @@
                         /* 
                          * Check that the packet data buffer
                          * does not cross a page boundary.
+			 *
+			 * XXX Fix this some day. eth1394 seems to trigger
+			 * it, but ignoring it doesn't seem to cause a
+			 * problem.
                          */
+#if 0
                         if (cross_bound((unsigned long)packet->data, 
                                         packet->data_size)>0) {
                                 /* FIXME: do something about it */
@@ -699,7 +714,7 @@
                                       "cross page boundary", __FUNCTION__,
                                       packet->data, packet->data_size);
                         }
-
+#endif
                         d->prg_cpu[idx]->end.address = cpu_to_le32(
                                 pci_map_single(ohci->dev, packet->data,
                                                packet->data_size,
@@ -3190,6 +3205,7 @@
 		ohci->selfid_swap = 1;
 #endif
 
+
 #ifndef PCI_DEVICE_ID_NVIDIA_NFORCE2_FW
 #define PCI_DEVICE_ID_NVIDIA_NFORCE2_FW 0x006e
 #endif
Index: trunk/ohci1394.h
===================================================================
--- trunk/ohci1394.h	(revision 1159)
+++ trunk/ohci1394.h	(revision 1160)
@@ -238,14 +238,13 @@
 
 static inline int cross_bound(unsigned long addr, unsigned int size)
 {
-	int cross=0;
-	if (size>PAGE_SIZE) {
-		cross = size/PAGE_SIZE;
-		size -= cross*PAGE_SIZE;
-	}
-	if ((PAGE_SIZE-addr%PAGE_SIZE)<size)
-		cross++;
-	return cross;
+	if (size > PAGE_SIZE)
+		return 1;
+
+	if (addr >> PAGE_SHIFT != (addr + size - 1) >> PAGE_SHIFT)
+		return 1;
+
+	return 0;
 }
 
 /*

-- 
Stefan Richter
-=====-==--- --== =-==-
http://arcgraph.de/sr/




