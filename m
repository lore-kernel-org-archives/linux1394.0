Subject: Re: contiguos iso stream and bus resets
References: <87wuciwc20.fsf@hurin.monom.org>
From: Daniel Wagner <wagi@gmx.ch>
In-Reply-To: <87wuciwc20.fsf@hurin.monom.org> (Daniel Wagner's message of
 "Tue, 09 Sep 2003 11:23:03 +0200")
Message-ID: <877k4ectjy.fsf@hurin.monom.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep 12 01:23:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

Here some more info on the 'issue'.

With this [1] simple test program I see following packets on the 
IEEE 1394 bus (3 devices on the bus, verifyed with FireSpy) :

... | CS ST | CS ST BR1 PhyID0 PhyID0 PhyID0 | CS ST | CS ST | CS | CS | ...

CS = Cycle Start
ST = Streaming
BR1 = Bus Reset 1

The bus reset was triggered by the FireSpy device.

To figure out what is going on I inserted some printk in the ieee1394
modules to get a better understanding what's going on.


+++ ohci1394.c	2003-09-12 09:34:54.705495592 +0200
@@ -215,6 +215,8 @@ static inline void packet_swab(quadlet_t
 #define packet_swab(w,x)
 #endif /* !LITTLE_ENDIAN */
 
+static void dump_iso_xmit_ctxs (struct ti_ohci *ohci, char *msg);
+
 /***********************************
  * IEEE-1394 functionality section *
  ***********************************/
@@ -1919,6 +1921,7 @@ static void ohci_iso_xmit_task(unsigned 
 	int wake = 0;
 	int count;
 
+	dump_iso_xmit_ctxs (xmit->ohci, "ohci_iso_xmit_task");
 	/* check the whole buffer if necessary, starting at pkt_dma */
 	for (count = 0; count < iso->buf_packets; count++) {
 		int cycle;
@@ -2300,6 +2303,7 @@ static irqreturn_t ohci_irq_handler(int 
 	}
 
 	if (event & OHCI1394_busReset) {
+	        dump_iso_xmit_ctxs (ohci, "busReset");
 		/* The busReset event bit can't be cleared during the
 		 * selfID phase, so we disable busReset interrupts, to
 		 * avoid burying the cpu in interrupt requests. */
@@ -2406,6 +2410,7 @@ static irqreturn_t ohci_irq_handler(int 
 		event &= ~OHCI1394_isochTx;
 	}
 	if (event & OHCI1394_selfIDComplete) {
+	        dump_iso_xmit_ctxs (ohci, "busReset");
 		if (host->in_bus_reset) {
 			node_id = reg_read(ohci, OHCI1394_NodeID);
 
@@ -3699,6 +3704,31 @@ void ohci1394_unregister_iso_tasklet(str
 	spin_unlock_irqrestore(&ohci->iso_tasklet_list_lock, flags);
 }
 
+static void dump_iso_xmit_ctxs (struct ti_ohci *ohci, char *msg) 
+{
+  struct list_head *lh;
+  struct ohci1394_iso_tasklet *t;
+  unsigned long mask;
+
+  list_for_each (lh, &ohci->iso_tasklet_list) {
+    t = list_entry (lh, struct ohci1394_iso_tasklet, link);
+    mask = 1 << t->context;
+    
+    if (t->type == OHCI_ISO_TRANSMIT) {
+      struct hpsb_iso *iso = (struct hpsb_iso *) t->tasklet.data;
+      struct ohci_iso_xmit *xmit = iso->hostdata;
+
+      printk (KERN_INFO "dump_iso_xmit_ctxs: %s\n", msg);
+      printk (KERN_INFO "dump_iso_xmit_ctxs: ContextControlSet = %08x\n", 
+	      xmit->ContextControlSet);
+      printk (KERN_INFO "dump_iso_xmit_ctxs: ContextControlClear = %08x\n",
+	      xmit->ContextControlClear);
+      printk (KERN_INFO "dump_iso_xmit_ctxs: CommandPtr = %08x\n",
+	      xmit->CommandPtr);
+    }
+  }
+}
+
 EXPORT_SYMBOL(ohci1394_stop_context);
 EXPORT_SYMBOL(ohci1394_init_iso_tasklet);
 EXPORT_SYMBOL(ohci1394_register_iso_tasklet);

--- /tmp/linux-2.6.0-test5/drivers/ieee1394/raw1394.c	2003-09-08 21:49:51.000000000 +0200
+++ raw1394.c	2003-09-12 09:32:39.312078520 +0200
@@ -2064,6 +2064,8 @@ static void rawiso_activity_cb(struct hp
         struct list_head *lh;
         struct host_info *hi;
 
+	printk (KERN_INFO "rawiso_activity_cb called\n");
+
         spin_lock_irqsave(&host_info_lock, flags);
         hi = find_host_info(iso->host);


Sep 12 09:37:25 napoli kernel: ohci1394: $Rev: 1045 $ Ben Collins <bcollins@debian.org>
Sep 12 09:37:25 napoli kernel: ohci1394_0: Remapped memory spaces reg 0xd0b55000
Sep 12 09:37:25 napoli kernel: ohci1394_0: Soft reset finished
Sep 12 09:37:25 napoli kernel: ohci1394_0: Iso contexts reg: 000000a8 implemented: 0000000f
Sep 12 09:37:25 napoli kernel: ohci1394_0: 4 iso receive contexts available
Sep 12 09:37:25 napoli kernel: ohci1394_0: Iso contexts reg: 00000098 implemented: 000000ff
Sep 12 09:37:25 napoli kernel: ohci1394_0: 8 iso transmit contexts available
Sep 12 09:37:25 napoli kernel: ohci1394_0: GUID: 08144356:0000193a
Sep 12 09:37:25 napoli kernel: ohci1394_0: Receive DMA ctx=0 initialized
Sep 12 09:37:25 napoli kernel: ohci1394_0: Receive DMA ctx=0 initialized
Sep 12 09:37:25 napoli kernel: ohci1394_0: Transmit DMA ctx=0 initialized
Sep 12 09:37:25 napoli kernel: ohci1394_0: Transmit DMA ctx=1 initialized
Sep 12 09:37:25 napoli kernel: ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[17]  MMIO=[40300000-403007ff]  Max Packet=[2048]
Sep 12 09:37:25 napoli kernel: ohci1394_0: request csr_rom address: c349c000
Sep 12 09:37:25 napoli kernel: ieee1394: CSR: setting expire to 98, HZ=1000
Sep 12 09:37:25 napoli kernel: ohci1394_0: IntEvent: 00800000
Sep 12 09:37:25 napoli kernel: ohci1394_0: OHCI1394_cycleInconsistent
Sep 12 09:37:25 napoli kernel: ohci1394_0: IntEvent: 00020010
Sep 12 09:37:25 napoli kernel: ohci1394_0: irq_handler: Bus reset requested
Sep 12 09:37:25 napoli kernel: ohci1394_0: Cancel request received
Sep 12 09:37:25 napoli kernel: ohci1394_0: Got RQPkt interrupt status=0x00008409
Sep 12 09:37:25 napoli kernel: ohci1394_0: Single packet rcv'd
Sep 12 09:37:25 napoli kernel: ohci1394_0: Got phy packet ctx=0 ... discarded
Sep 12 09:37:25 napoli kernel: ohci1394_0: IntEvent: 00010000
Sep 12 09:37:25 napoli kernel: ohci1394_0: SelfID interrupt received (phyid 0, not root)
Sep 12 09:37:25 napoli kernel: ohci1394_0: SelfID packet 0x807f8c96 received
Sep 12 09:37:25 napoli kernel: ieee1394: Including SelfID 0x968c7f80
Sep 12 09:37:25 napoli kernel: ohci1394_0: SelfID for this node is 0x807f8c96
Sep 12 09:37:25 napoli kernel: ohci1394_0: SelfID packet 0x817f80e0 received
Sep 12 09:37:25 napoli kernel: ieee1394: Including SelfID 0xe0807f81
Sep 12 09:37:25 napoli kernel: ohci1394_0: SelfID packet 0x827f8974 received
Sep 12 09:37:25 napoli kernel: ieee1394: Including SelfID 0x74897f82
Sep 12 09:37:25 napoli kernel: ohci1394_0: SelfID complete
Sep 12 09:37:25 napoli kernel: ohci1394_0: PhyReqFilter=ffffffffffffffff
Sep 12 09:37:25 napoli kernel: ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC2 node_id: 0xFFC0
Sep 12 09:37:25 napoli kernel: ieee1394: NodeMgr: Processing host reset for knodemgrd_0
Sep 12 09:37:25 napoli kernel: ieee1394: send packet 400: ffc20140 ffc0ffff f0000234
...

Then I have started the test application:

Sep 12 09:43:51 napoli kernel: raw1394:reset_notification called - switch ON 
Sep 12 09:43:51 napoli kernel: rawiso_activity_cb called
Sep 12 09:43:52 napoli kernel: ohci1394_0: IntEvent: 00000040 
Sep 12 09:43:52 napoli kernel: dump_iso_xmit_ctxs: ohci_iso_xmit_task
Sep 12 09:43:52 napoli kernel: dump_iso_xmit_ctxs: ContextControlSet = 00000200
Sep 12 09:43:52 napoli kernel: dump_iso_xmit_ctxs: ContextControlClear = 00000204
Sep 12 09:43:52 napoli kernel: dump_iso_xmit_ctxs: CommandPtr = 0000020c
Sep 12 09:43:52 napoli kernel: rawiso_activity_cb called
Sep 12 09:43:52 napoli kernel: ohci1394_0: IntEvent: 00000040
Sep 12 09:43:52 napoli kernel: dump_iso_xmit_ctxs: ohci_iso_xmit_task
Sep 12 09:43:52 napoli kernel: dump_iso_xmit_ctxs: ContextControlSet = 00000200
Sep 12 09:43:52 napoli kernel: dump_iso_xmit_ctxs: ContextControlClear = 00000204
Sep 12 09:43:52 napoli kernel: dump_iso_xmit_ctxs: CommandPtr = 0000020c
Sep 12 09:43:52 napoli kernel: rawiso_activity_cb called
Sep 12 09:43:52 napoli kernel: ohci1394_0: IntEvent: 00000040
Sep 12 09:43:52 napoli kernel: dump_iso_xmit_ctxs: ohci_iso_xmit_task
Sep 12 09:43:52 napoli kernel: dump_iso_xmit_ctxs: ContextControlSet = 00000200
Sep 12 09:43:52 napoli kernel: dump_iso_xmit_ctxs: ContextControlClear = 00000204
Sep 12 09:43:52 napoli kernel: dump_iso_xmit_ctxs: CommandPtr = 0000020c
Sep 12 09:43:52 napoli kernel: rawiso_activity_cb called
Sep 12 09:43:52 napoli kernel: ohci1394_0: IntEvent: 00000040
Sep 12 09:43:52 napoli kernel: dump_iso_xmit_ctxs: ohci_iso_xmit_task
Sep 12 09:43:52 napoli kernel: dump_iso_xmit_ctxs: ContextControlSet = 00000200
Sep 12 09:43:52 napoli kernel: dump_iso_xmit_ctxs: ContextControlClear = 00000204

...

Sep 12 09:45:28 napoli kernel: dump_iso_xmit_ctxs: ohci_iso_xmit_task
Sep 12 09:45:28 napoli kernel: dump_iso_xmit_ctxs: ContextControlSet = 00000200
Sep 12 09:45:28 napoli kernel: dump_iso_xmit_ctxs: ContextControlClear = 00000204
Sep 12 09:45:28 napoli kernel: dump_iso_xmit_ctxs: CommandPtr = 0000020c
Sep 12 09:45:28 napoli kernel: rawiso_activity_cb called
Sep 12 09:45:28 napoli kernel: ohci1394_0: IntEvent: 00020010
Sep 12 09:45:28 napoli kernel: dump_iso_xmit_ctxs: busReset
Sep 12 09:45:28 napoli kernel: dump_iso_xmit_ctxs: ContextControlSet = 00000200
Sep 12 09:45:28 napoli kernel: dump_iso_xmit_ctxs: ContextControlClear = 00000204
Sep 12 09:45:28 napoli kernel: dump_iso_xmit_ctxs: CommandPtr = 0000020c
Sep 12 09:45:28 napoli kernel: ohci1394_0: irq_handler: Bus reset requested
Sep 12 09:45:28 napoli kernel: ohci1394_0: Cancel request received
Sep 12 09:45:28 napoli kernel: ohci1394_0: Got RQPkt interrupt status=0x00008409
Sep 12 09:45:28 napoli kernel: ohci1394_0: Single packet rcv'd
Sep 12 09:45:28 napoli kernel: ohci1394_0: Got phy packet ctx=0 ... discarded
Sep 12 09:45:28 napoli kernel: ohci1394_0: IntEvent: 00010000
Sep 12 09:45:28 napoli kernel: dump_iso_xmit_ctxs: busReset
Sep 12 09:45:28 napoli kernel: dump_iso_xmit_ctxs: ContextControlSet = 00000200
Sep 12 09:45:28 napoli kernel: dump_iso_xmit_ctxs: ContextControlClear = 00000204
Sep 12 09:45:28 napoli kernel: dump_iso_xmit_ctxs: CommandPtr = 0000020c
Sep 12 09:45:28 napoli kernel: ohci1394_0: SelfID interrupt received (phyid 0, not root)
Sep 12 09:45:28 napoli kernel: ohci1394_0: SelfID packet 0x807f8c94 received
Sep 12 09:45:28 napoli kernel: ieee1394: Including SelfID 0x948c7f80
Sep 12 09:45:28 napoli kernel: ohci1394_0: SelfID for this node is 0x807f8c94
Sep 12 09:45:28 napoli kernel: ohci1394_0: SelfID packet 0x817f80e2 received
Sep 12 09:45:28 napoli kernel: ieee1394: Including SelfID 0xe2807f81
Sep 12 09:45:28 napoli kernel: ohci1394_0: SelfID packet 0x827f8974 received
Sep 12 09:45:28 napoli kernel: ieee1394: Including SelfID 0x74897f82
Sep 12 09:45:28 napoli kernel: ohci1394_0: SelfID complete
Sep 12 09:45:28 napoli kernel: ohci1394_0: PhyReqFilter=ffffffffffffffff
Sep 12 09:45:28 napoli kernel: ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC2 node_id: 0xFFC0
Sep 12 09:45:28 napoli kernel: ieee1394: NodeMgr: Processing host reset for knodemgrd_0
Sep 12 09:45:29 napoli kernel: ieee1394: send packet 400: ffc2c140 ffc0ffff f0000234
Sep 12 09:45:29 napoli kernel: ohci1394_0: Inserting packet for node 0-02:1023, tlabel=48, tcode=0x4, speed=2
Sep 12 09:45:29 napoli kernel: ohci1394_0: Starting transmit DMA ctx=0
Sep 12 09:45:29 napoli kernel: ohci1394_0: IntEvent: 00000001
Sep 12 09:45:29 napoli kernel: ohci1394_0: Got reqTxComplete interrupt status=0x00008052
Sep 12 09:45:29 napoli kernel: ohci1394_0: Packet sent to node 2 tcode=0x4 tLabel=0x30 ack=0x12 spd=2 data=0x00000000 ctx=0
Sep 12 09:45:29 napoli kernel: ohci1394_0: IntEvent: 00000020
Sep 12 09:45:29 napoli kernel: ohci1394_0: Got RSPkt interrupt status=0x00008451
Sep 12 09:45:29 napoli kernel: ohci1394_0: Single packet rcv'd
Sep 12 09:45:29 napoli kernel: ohci1394_0: Packet received from node 2 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=28
Sep 12 09:45:29 napoli kernel: ieee1394: received packet: ffc0c060 ffc20000 00000000 1f0000c0
Sep 12 09:45:29 napoli kernel: ieee1394: Initiating ConfigROM request for node 0-00:1023
Sep 12 09:45:29 napoli kernel: ieee1394: send packet local: ffc05d40 ffc0ffff f0000400
Sep 12 09:45:29 napoli kernel: ieee1394: received packet: ffc05d40 ffc0ffff f0000400
Sep 12 09:45:29 napoli kernel: ieee1394: send packet local: ffc05d60 ffc00000 00000000 0fb00404
Sep 12 09:45:29 napoli kernel: ieee1394: received packet: ffc05d60 ffc00000 00000000 0fb00404
Sep 12 09:45:29 napoli kernel: ieee1394: send packet local: ffc06140 ffc0ffff f0000404
Sep 12 09:45:29 napoli kernel: ieee1394: received packet: ffc06140 ffc0ffff f0000404
Sep 12 09:45:29 napoli kernel: ieee1394: send packet local: ffc06160 ffc00000 00000000 34393331
Sep 12 09:45:29 napoli kernel: ieee1394: received packet: ffc06160 ffc00000 00000000 34393331
Sep 12 09:45:29 napoli kernel: ieee1394: send packet local: ffc06540 ffc0ffff f0000408
Sep 12 09:45:29 napoli kernel: ieee1394: received packet: ffc06540 ffc0ffff f0000408
Sep 12 09:45:29 napoli kernel: ieee1394: send packet local: ffc06560 ffc00000 00000000 02a000e0
Sep 12 09:45:29 napoli kernel: ieee1394: received packet: ffc06560 ffc00000 00000000 02a000e0
Sep 12 09:45:29 napoli kernel: ieee1394: send packet local: ffc06940 ffc0ffff f000040c
Sep 12 09:45:29 napoli kernel: ieee1394: received packet: ffc06940 ffc0ffff f000040c
Sep 12 09:45:29 napoli kernel: ieee1394: send packet local: ffc06960 ffc00000 00000000 56431408
Sep 12 09:45:29 napoli kernel: ieee1394: received packet: ffc06960 ffc00000 00000000 56431408
Sep 12 09:45:29 napoli kernel: ieee1394: send packet local: ffc06d40 ffc0ffff f0000410
Sep 12 09:45:29 napoli kernel: ieee1394: received packet: ffc06d40 ffc0ffff f0000410
Sep 12 09:45:29 napoli kernel: ieee1394: send packet local: ffc06d60 ffc00000 00000000 3a190000
Sep 12 09:45:29 napoli kernel: ieee1394: received packet: ffc06d60 ffc00000 00000000 3a190000
Sep 12 09:45:29 napoli kernel: ieee1394: Initiating ConfigROM request for node 0-01:1023
Sep 12 09:45:29 napoli kernel: ieee1394: send packet 400: ffc10d40 ffc0ffff f0000400
Sep 12 09:45:29 napoli kernel: ohci1394_0: Inserting packet for node 0-01:1023, tlabel=3, tcode=0x4, speed=2
Sep 12 09:45:29 napoli kernel: ohci1394_0: Waking transmit DMA ctx=0
Sep 12 09:45:29 napoli kernel: ohci1394_0: IntEvent: 00000001
Sep 12 09:45:29 napoli kernel: ohci1394_0: Got reqTxComplete interrupt status=0x00008043
Sep 12 09:45:29 napoli kernel: ohci1394_0: Packet sent to node 1 tcode=0x4 tLabel=0x03 ack=0x3 spd=2 data=0x00000000 ctx=0
Sep 12 09:45:29 napoli kernel: ieee1394: send packet 400: ffc11140 ffc0ffff f0000400
Sep 12 09:45:29 napoli kernel: ohci1394_0: Inserting packet for node 0-01:1023, tlabel=4, tcode=0x4, speed=2
Sep 12 09:45:29 napoli kernel: ohci1394_0: Waking transmit DMA ctx=0
Sep 12 09:45:29 napoli kernel: ohci1394_0: IntEvent: 00000001
Sep 12 09:45:29 napoli kernel: ohci1394_0: Got reqTxComplete interrupt status=0x00008043
Sep 12 09:45:29 napoli kernel: ohci1394_0: Packet sent to node 1 tcode=0x4 tLabel=0x04 ack=0x3 spd=2 data=0x00000000 ctx=0
Sep 12 09:45:29 napoli kernel: ieee1394: send packet 400: ffc11540 ffc0ffff f0000400
Sep 12 09:45:29 napoli kernel: ohci1394_0: Inserting packet for node 0-01:1023, tlabel=5, tcode=0x4, speed=2
Sep 12 09:45:29 napoli kernel: ohci1394_0: Waking transmit DMA ctx=0
Sep 12 09:45:29 napoli kernel: ohci1394_0: IntEvent: 00000001
Sep 12 09:45:29 napoli kernel: ohci1394_0: Got reqTxComplete interrupt status=0x00008043
Sep 12 09:45:29 napoli kernel: ohci1394_0: Packet sent to node 1 tcode=0x4 tLabel=0x05 ack=0x3 spd=2 data=0x00000000 ctx=0
Sep 12 09:45:30 napoli kernel: ieee1394: ConfigROM quadlet transaction error for node 0-01:1023
Sep 12 09:45:30 napoli kernel: ieee1394: Initiating ConfigROM request for node 0-02:1023
Sep 12 09:45:30 napoli kernel: ieee1394: send packet 400: ffc2c540 ffc0ffff f0000400
Sep 12 09:45:30 napoli kernel: ohci1394_0: Inserting packet for node 0-02:1023, tlabel=49, tcode=0x4, speed=2
Sep 12 09:45:30 napoli kernel: ohci1394_0: Waking transmit DMA ctx=0
Sep 12 09:45:30 napoli kernel: ohci1394_0: IntEvent: 00000001
Sep 12 09:45:30 napoli kernel: ohci1394_0: Got reqTxComplete interrupt status=0x00008052
Sep 12 09:45:30 napoli kernel: ohci1394_0: Packet sent to node 2 tcode=0x4 tLabel=0x31 ack=0x12 spd=2 data=0x00000000 ctx=0
Sep 12 09:45:30 napoli kernel: ohci1394_0: IntEvent: 00000020
Sep 12 09:45:30 napoli kernel: ohci1394_0: Got RSPkt interrupt status=0x00008451
Sep 12 09:45:30 napoli kernel: ohci1394_0: Single packet rcv'd
Sep 12 09:45:30 napoli kernel: ohci1394_0: Packet received from node 2 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=36
Sep 12 09:45:30 napoli kernel: ieee1394: received packet: ffc0c460 ffc20000 00000000 ee3c2f04
Sep 12 09:45:30 napoli kernel: ieee1394: send packet 400: ffc2c940 ffc0ffff f0000404
Sep 12 09:45:30 napoli kernel: ohci1394_0: Inserting packet for node 0-02:1023, tlabel=50, tcode=0x4, speed=2
Sep 12 09:45:30 napoli kernel: ohci1394_0: Waking transmit DMA ctx=0
Sep 12 09:45:30 napoli kernel: ohci1394_0: IntEvent: 00000001
Sep 12 09:45:30 napoli kernel: ohci1394_0: Got reqTxComplete interrupt status=0x00008052
Sep 12 09:45:30 napoli kernel: ohci1394_0: Packet sent to node 2 tcode=0x4 tLabel=0x32 ack=0x12 spd=2 data=0x00000000 ctx=0
Sep 12 09:45:30 napoli kernel: ohci1394_0: IntEvent: 00000020
Sep 12 09:45:30 napoli kernel: ohci1394_0: Got RSPkt interrupt status=0x00008451
Sep 12 09:45:30 napoli kernel: ohci1394_0: Single packet rcv'd
Sep 12 09:45:30 napoli kernel: ohci1394_0: Packet received from node 2 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=36
Sep 12 09:45:30 napoli kernel: ieee1394: received packet: ffc0c860 ffc20000 00000000 34393331
Sep 12 09:45:30 napoli kernel: ieee1394: send packet 400: ffc2cd40 ffc0ffff f0000408
Sep 12 09:45:30 napoli kernel: ohci1394_0: Inserting packet for node 0-02:1023, tlabel=51, tcode=0x4, speed=2
Sep 12 09:45:30 napoli kernel: ohci1394_0: Waking transmit DMA ctx=0
Sep 12 09:45:30 napoli kernel: ohci1394_0: IntEvent: 00000001
Sep 12 09:45:30 napoli kernel: ohci1394_0: Got reqTxComplete interrupt status=0x00008052
Sep 12 09:45:30 napoli kernel: ohci1394_0: Packet sent to node 2 tcode=0x4 tLabel=0x33 ack=0x12 spd=2 data=0x00000000 ctx=0
Sep 12 09:45:30 napoli kernel: ohci1394_0: IntEvent: 00000020
Sep 12 09:45:30 napoli kernel: ohci1394_0: Got RSPkt interrupt status=0x00008451
Sep 12 09:45:30 napoli kernel: ohci1394_0: Single packet rcv'd
Sep 12 09:45:30 napoli kernel: ohci1394_0: Packet received from node 2 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=36
Sep 12 09:45:30 napoli kernel: ieee1394: received packet: ffc0cc60 ffc20000 00000000 228164f0
Sep 12 09:45:30 napoli kernel: ieee1394: send packet 400: ffc2d140 ffc0ffff f000040c
Sep 12 09:45:30 napoli kernel: ohci1394_0: Inserting packet for node 0-02:1023, tlabel=52, tcode=0x4, speed=2
Sep 12 09:45:30 napoli kernel: ohci1394_0: Waking transmit DMA ctx=0
Sep 12 09:45:30 napoli kernel: ohci1394_0: IntEvent: 00000001
Sep 12 09:45:30 napoli kernel: ohci1394_0: Got reqTxComplete interrupt status=0x00008052
Sep 12 09:45:30 napoli kernel: ohci1394_0: Packet sent to node 2 tcode=0x4 tLabel=0x34 ack=0x12 spd=2 data=0x00000000 ctx=0
Sep 12 09:45:30 napoli kernel: ohci1394_0: IntEvent: 00000020
Sep 12 09:45:30 napoli kernel: ohci1394_0: Got RSPkt interrupt status=0x00008451
Sep 12 09:45:30 napoli kernel: ohci1394_0: Single packet rcv'd
Sep 12 09:45:30 napoli kernel: ohci1394_0: Packet received from node 2 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=36
Sep 12 09:45:30 napoli kernel: ieee1394: received packet: ffc0d060 ffc20000 00000000 10f50700
Sep 12 09:45:30 napoli kernel: ieee1394: send packet 400: ffc2d540 ffc0ffff f0000410
Sep 12 09:45:30 napoli kernel: ohci1394_0: Inserting packet for node 0-02:1023, tlabel=53, tcode=0x4, speed=2
Sep 12 09:45:30 napoli kernel: ohci1394_0: Waking transmit DMA ctx=0
Sep 12 09:45:30 napoli kernel: ohci1394_0: IntEvent: 00000001
Sep 12 09:45:30 napoli kernel: ohci1394_0: Got reqTxComplete interrupt status=0x00008052
Sep 12 09:45:30 napoli kernel: ohci1394_0: Packet sent to node 2 tcode=0x4 tLabel=0x35 ack=0x12 spd=2 data=0x00000000 ctx=0
Sep 12 09:45:30 napoli kernel: ohci1394_0: IntEvent: 00000020
Sep 12 09:45:30 napoli kernel: ohci1394_0: Got RSPkt interrupt status=0x00008451
Sep 12 09:45:30 napoli kernel: ohci1394_0: Single packet rcv'd
Sep 12 09:45:30 napoli kernel: ohci1394_0: Packet received from node 2 ack=0x11 spd=2 tcode=0x6 length=20 ctx=0 tlabel=36
Sep 12 09:45:30 napoli kernel: ieee1394: received packet: ffc0d460 ffc20000 00000000 04110200

And then the log ends there.  'IntEvent 00000040' (== isochTx) is not
triggered anymore.  As I understand things the isochTx is used to tell
the raw1394 subsystem to fill the dma buffers.  But this never
happends after a bus reset, so I guess the list of packets in the dma
buffer is not traffersed anymore and therefore the isochTx not fired.
So I think the FIFO runs empty (seethe two packets packets after the
bus reset).  The question is now why the FIFO runs empty?  Any tips
are highly appriciated.

thanks,
daniel

Software:
linux-2.6.0-test5

Hardware:
02:09.0 FireWire (IEEE 1394): Texas Instruments TSB12LV26 IEEE-1394 Controller (Link) (prog-if 10 [OHCI])
        Subsystem: Unibrain S.A.: Unknown device 8010
        Flags: bus master, medium devsel, latency 66, IRQ 17
        Memory at 40300000 (32-bit, non-prefetchable) [size=2K]
        Memory at 40100000 (32-bit, non-prefetchable) [size=16K]
        Capabilities: [44] Power Management version 1

[1] http://marc.theaimsgroup.com/?l=linux1394-devel&m=106309954903689&w=2



