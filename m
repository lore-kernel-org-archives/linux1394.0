Subject: dvgrab stops working after some time.
From: q@nupi.com
Content-Type: multipart/mixed; boundary="=-PdBmfdxO8D024vy6hdNA"
Message-Id: <1042632832.1611.17.camel@x30>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 15 04:15:02 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=-PdBmfdxO8D024vy6hdNA
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi,

i have a Adaptect FireConnect AFW-1430(CardBus), 
using the modules from 2.4.20 or the latest svn checkout the cards works
fine for about 10 minutes, capturing images from a DV-Cam. but than the
image is suddenly broken; with strange green pixels in it. the only way
to get the image back, ist to remove and insert the modules raw1394 and
ohci1394. than all is fine for some minutes.
switching on the debug option in the kernel revealed nothing special 
in that moment. any ideas?

thanks,
q


-----snip------
lspci -vv 02:00
02:00.0 FireWire (IEEE 1394): NEC Corporation IEEE 1394 [OrangeLink]
Host Controller (rev 03) (prog-if 10 [OHCI])
        Subsystem: NEC Corporation: Unknown device 0063
        Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop-
ParErr- Stepping- SERR- FastB2B-
        Status: Cap+ 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=medium >TAbort-
<TAbort- <MAbort- >SERR- <PERR-
        Latency: 64
        Interrupt: pin A routed to IRQ 11
        Region 0: Memory at 10800000 (32-bit, non-prefetchable)
[size=4K]
        Region 1: Memory at 10801000 (32-bit, non-prefetchable)
[size=256]
        Region 2: Memory at 10801100 (32-bit, non-prefetchable)
[size=256]
        Capabilities: [60] Power Management version 2
                Flags: PMEClk- DSI- D1- D2+ AuxCurrent=0mA
PME(D0-,D1-,D2+,D3hot+,D3cold-)
                Status: D0 PME-Enable- DSel=0 DScale=0 PME-

-----snip------
lspci -vv -s 01:00.2
01:00.2 FireWire (IEEE 1394): Ricoh Co Ltd R5C552 IEEE 1394 Controller
(prog-if
10 [OHCI])
        Subsystem: IBM ThinkPad A/T/X Series
        Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop-
ParErr- Stepping- SERR+ FastB2B-
        Status: Cap+ 66Mhz- UDF- FastB2B- ParErr- DEVSEL=medium >TAbort-
<TAbort- <MAbort- >SERR- <PERR-
        Latency: 64 (500ns min, 1000ns max)
        Interrupt: pin C routed to IRQ 11
        Region 0: Memory at d0201000 (32-bit, non-prefetchable)
[size=2K]
        Capabilities: [dc] Power Management version 2
                Flags: PMEClk- DSI- D1- D2- AuxCurrent=0mA
PME(D0+,D1-,D2-,D3hot+,D3cold+)
                Status: D0 PME-Enable- DSel=0 DScale=2 PME+


--=-PdBmfdxO8D024vy6hdNA
Content-Disposition: attachment; filename=syslog.txt
Content-Type: text/plain; name=syslog.txt; charset=ISO-8859-15
Content-Transfer-Encoding: 7bit

Jan 15 13:10:04 x30 kernel: ohci1394_0: Freeing dma_rcv_ctx 0
Jan 15 13:10:04 x30 kernel: ohci1394_0: Freeing dma_trm_ctx 0
Jan 15 13:10:04 x30 kernel: ohci1394_0: Freeing dma_trm_ctx 1
Jan 15 13:10:04 x30 kernel: ieee1394: NodeMgr: Exiting thread for <NULL>
Jan 15 13:10:04 x30 kernel: ieee1394: Host removed: Node[00:1023]  GUID[0030952410002f50]  [Linux OHCI-1394]
Jan 15 13:10:04 x30 kernel: ohci1394_1: Soft reset finished
Jan 15 13:10:04 x30 kernel: ohci1394_1: Freeing dma_rcv_ctx 0
Jan 15 13:10:04 x30 kernel: ohci1394_1: Freeing dma_rcv_ctx 0
Jan 15 13:10:04 x30 kernel: ohci1394_1: Freeing dma_trm_ctx 0
Jan 15 13:10:04 x30 kernel: ohci1394_1: Freeing dma_trm_ctx 1
Jan 15 13:10:10 x30 kernel: ohci1394: $Rev$ Ben Collins <bcollins@debian.org>
Jan 15 13:10:10 x30 kernel: PCI: Found IRQ 11 for device 01:00.2
Jan 15 13:10:10 x30 kernel: PCI: Sharing IRQ 11 with 00:1d.2
Jan 15 13:10:10 x30 kernel: PCI: Sharing IRQ 11 with 00:1f.1
Jan 15 13:10:10 x30 kernel: PCI: Sharing IRQ 11 with 01:02.0
Jan 15 13:10:10 x30 kernel: ohci1394_0: Remapped memory spaces reg 0xd09fc000
Jan 15 13:10:10 x30 kernel: ohci1394_0: Soft reset finished
Jan 15 13:10:10 x30 kernel: ohci1394_0: Iso contexts reg: 000000a8 implemented: 0000000f
Jan 15 13:10:10 x30 kernel: ohci1394_0: 4 iso receive contexts available
Jan 15 13:10:10 x30 kernel: ohci1394_0: Iso contexts reg: 00000098 implemented: 0000000f
Jan 15 13:10:10 x30 kernel: ohci1394_0: 4 iso transmit contexts available
Jan 15 13:10:10 x30 kernel: ohci1394_0: GUID: 00061b02:0100f53a
Jan 15 13:10:10 x30 kernel: ohci1394_0: Receive DMA ctx=0 initialized
Jan 15 13:10:10 x30 kernel: ohci1394_0: Receive DMA ctx=0 initialized
Jan 15 13:10:10 x30 kernel: ohci1394_0: Transmit DMA ctx=0 initialized
Jan 15 13:10:10 x30 kernel: ohci1394_0: Transmit DMA ctx=1 initialized
Jan 15 13:10:10 x30 kernel: ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[11]  MMIO=[d0201000-d02017ff]  Max Packet=[2048]
Jan 15 13:10:10 x30 kernel: ohci1394_0: request csr_rom address: ce380000
Jan 15 13:10:10 x30 kernel: ohci1394_0: IntEvent: 00030010
Jan 15 13:10:10 x30 kernel: ohci1394_0: irq_handler: Bus reset requested
Jan 15 13:10:10 x30 kernel: ohci1394_0: Cancel request received
Jan 15 13:10:10 x30 kernel: ohci1394_0: Got RQPkt interrupt status=0x00008409
Jan 15 13:10:10 x30 kernel: ohci1394_0: SelfID interrupt received (phyid 0, root)
Jan 15 13:10:10 x30 kernel: ohci1394_0: SelfID packet 0x807f8852 received
Jan 15 13:10:10 x30 kernel: ieee1394: Including SelfID 0x52887f80
Jan 15 13:10:10 x30 kernel: ohci1394_0: SelfID for this node is 0x807f8852
Jan 15 13:10:10 x30 kernel: ohci1394_0: SelfID complete
Jan 15 13:10:10 x30 kernel: ohci1394_0: PhyReqFilter=ffffffffffffffff
Jan 15 13:10:10 x30 kernel: 
Jan 15 13:10:10 x30 kernel: ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC0 node_id: 0xFFC0
Jan 15 13:10:10 x30 kernel: ieee1394: NodeMgr: Processing host reset for ohci1394
Jan 15 13:10:10 x30 kernel: ohci1394_0: Single packet rcv'd
Jan 15 13:10:10 x30 kernel: ohci1394_0: Got phy packet ctx=0 ... discarded
Jan 15 13:10:10 x30 kernel: ohci1394_1: Unexpected PCI resource length of 1000!
Jan 15 13:10:10 x30 kernel: ohci1394_1: Remapped memory spaces reg 0xd0afb000
Jan 15 13:10:10 x30 kernel: ohci1394_1: Soft reset finished
Jan 15 13:10:10 x30 kernel: ohci1394_1: Iso contexts reg: 000000a8 implemented: 0000000f
Jan 15 13:10:10 x30 kernel: ohci1394_1: 4 iso receive contexts available
Jan 15 13:10:10 x30 kernel: ohci1394_1: Iso contexts reg: 00000098 implemented: 0000000f
Jan 15 13:10:10 x30 kernel: ohci1394_1: 4 iso transmit contexts available
Jan 15 13:10:10 x30 kernel: ohci1394_1: GUID: 00309524:10002f50
Jan 15 13:10:10 x30 kernel: ohci1394_1: Receive DMA ctx=0 initialized
Jan 15 13:10:10 x30 kernel: ohci1394_1: Receive DMA ctx=0 initialized
Jan 15 13:10:10 x30 kernel: ohci1394_1: Transmit DMA ctx=0 initialized
Jan 15 13:10:10 x30 kernel: ohci1394_1: Transmit DMA ctx=1 initialized
Jan 15 13:10:10 x30 kernel: ohci1394_1: OHCI-1394 1.0 (PCI): IRQ=[11]  MMIO=[10800000-108007ff]  Max Packet=[1024]
Jan 15 13:10:10 x30 kernel: ohci1394_1: request csr_rom address: c065c000
Jan 15 13:10:10 x30 kernel: ohci1394_1: IntEvent: 00030010
Jan 15 13:10:10 x30 kernel: ohci1394_1: irq_handler: Bus reset requested
Jan 15 13:10:10 x30 kernel: ohci1394_1: Cancel request received
Jan 15 13:10:10 x30 kernel: ohci1394_1: Got RQPkt interrupt status=0x00008409
Jan 15 13:10:10 x30 kernel: ohci1394_1: SelfID interrupt received (phyid 0, root)
Jan 15 13:10:10 x30 kernel: ohci1394_1: SelfID packet 0x807f8d56 received
Jan 15 13:10:10 x30 kernel: ieee1394: Including SelfID 0x568d7f80
Jan 15 13:10:10 x30 kernel: ohci1394_1: SelfID for this node is 0x807f8d56
Jan 15 13:10:10 x30 kernel: ohci1394_1: SelfID complete
Jan 15 13:10:10 x30 kernel: ohci1394_1: PhyReqFilter=ffffffffffffffff
Jan 15 13:10:10 x30 kernel: 
Jan 15 13:10:10 x30 kernel: ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC0 node_id: 0xFFC0
Jan 15 13:10:10 x30 kernel: ieee1394: NodeMgr: Processing host reset for ohci1394
Jan 15 13:10:10 x30 kernel: ohci1394_1: Single packet rcv'd
Jan 15 13:10:10 x30 kernel: ohci1394_1: Got phy packet ctx=0 ... discarded
Jan 15 13:10:10 x30 kernel: ieee1394: Initiating ConfigROM request for node 00:1023
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc00140 ffc0ffff f0000400
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc00140 ffc0ffff f0000400
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc00160 ffc00000 00000000 c43b0404
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc00160 ffc00000 00000000 c43b0404
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc00540 ffc0ffff f0000404
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc00540 ffc0ffff f0000404
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc00560 ffc00000 00000000 34393331
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc00560 ffc00000 00000000 34393331
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc00940 ffc0ffff f0000408
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc00940 ffc0ffff f0000408
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc00960 ffc00000 00000000 02a000e0
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc00960 ffc00000 00000000 02a000e0
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc00d40 ffc0ffff f000040c
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc00d40 ffc0ffff f000040c
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc00d60 ffc00000 00000000 021b0600
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc00d60 ffc00000 00000000 021b0600
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc01140 ffc0ffff f0000410
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc01140 ffc0ffff f0000410
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc01160 ffc00000 00000000 3af50001
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc01160 ffc00000 00000000 3af50001
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc01540 ffc0ffff f0000400
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc01540 ffc0ffff f0000400
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc01560 ffc00000 00000000 c43b0404
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc01560 ffc00000 00000000 c43b0404
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc01940 ffc0ffff f0000414
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc01940 ffc0ffff f0000414
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc01960 ffc00000 00000000 fb230300
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc01960 ffc00000 00000000 fb230300
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc01d40 ffc0ffff f0000418
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc01d40 ffc0ffff f0000418
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc01d60 ffc00000 00000000 00000003
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc01d60 ffc00000 00000000 00000003
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc02140 ffc0ffff f000041c
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc02140 ffc0ffff f000041c
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc02160 ffc00000 00000000 02000081
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc02160 ffc00000 00000000 02000081
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc02540 ffc0ffff f0000424
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc02540 ffc0ffff f0000424
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc02560 ffc00000 00000000 ab030600
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc02560 ffc00000 00000000 ab030600
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc02940 ffc0ffff f0000420
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc02940 ffc0ffff f0000420
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc02960 ffc00000 00000000 c083000c
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc02960 ffc00000 00000000 c083000c
Jan 15 13:10:10 x30 kernel: ieee1394: NodeMgr: raw=0xe000a002 irmc=1 cmc=1 isc=1 bmc=0 pmc=0 cyc_clk_acc=0 max_rec=2048 gen=0 lspd=2
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc02d40 ffc0ffff f0000400
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc02d40 ffc0ffff f0000400
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc02d60 ffc00000 00000000 c43b0404
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc02d60 ffc00000 00000000 c43b0404
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc03140 ffc0ffff f0000414
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc03140 ffc0ffff f0000414
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc03160 ffc00000 00000000 fb230300
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc03160 ffc00000 00000000 fb230300
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc03540 ffc0ffff f0000418
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc03540 ffc0ffff f0000418
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc03560 ffc00000 00000000 00000003
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc03560 ffc00000 00000000 00000003
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc03940 ffc0ffff f000041c
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc03940 ffc0ffff f000041c
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc03960 ffc00000 00000000 02000081
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc03960 ffc00000 00000000 02000081
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc03d40 ffc0ffff f0000424
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc03d40 ffc0ffff f0000424
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc03d60 ffc00000 00000000 ab030600
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc03d60 ffc00000 00000000 ab030600
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc04140 ffc0ffff f0000428
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc04140 ffc0ffff f0000428
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc04160 ffc00000 00000000 00000000
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc04160 ffc00000 00000000 00000000
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc04540 ffc0ffff f000042c
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc04540 ffc0ffff f000042c
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc04560 ffc00000 00000000 00000000
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc04560 ffc00000 00000000 00000000
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc04940 ffc0ffff f0000430
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc04940 ffc0ffff f0000430
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc04960 ffc00000 00000000 756e694c
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc04960 ffc00000 00000000 756e694c
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc04d40 ffc0ffff f0000434
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc04d40 ffc0ffff f0000434
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc04d60 ffc00000 00000000 484f2078
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc04d60 ffc00000 00000000 484f2078
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc05140 ffc0ffff f0000438
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc05140 ffc0ffff f0000438
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc05160 ffc00000 00000000 312d4943
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc05160 ffc00000 00000000 312d4943
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc05540 ffc0ffff f000043c
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc05540 ffc0ffff f000043c
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc05560 ffc00000 00000000 00343933
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc05560 ffc00000 00000000 00343933
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc05940 ffc0ffff f0000420
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc05940 ffc0ffff f0000420
Jan 15 13:10:10 x30 kernel: ieee1394: send packet local: ffc05960 ffc00000 00000000 c083000c
Jan 15 13:10:10 x30 kernel: ieee1394: received packet: ffc05960 ffc00000 00000000 c083000c
Jan 15 13:10:10 x30 kernel: ieee1394: vendor_id=0x000000 [Linux OHCI-1394], capabilities=0x0083c0
Jan 15 13:10:10 x30 kernel: ieee1394: Host added: ID:BUS[00:1023]  GUID[00061b020100f53a]  [XEROX CORPORATION] (Linux OHCI-1394)
Jan 15 13:10:11 x30 kernel: ieee1394: Initiating ConfigROM request for node 00:1023
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc00140 ffc0ffff f0000400
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc00140 ffc0ffff f0000400
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc00160 ffc00000 00000000 56a50404
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc00160 ffc00000 00000000 56a50404
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc00540 ffc0ffff f0000404
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc00540 ffc0ffff f0000404
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc00560 ffc00000 00000000 34393331
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc00560 ffc00000 00000000 34393331
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc00940 ffc0ffff f0000408
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc00940 ffc0ffff f0000408
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc00960 ffc00000 00000000 029000e0
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc00960 ffc00000 00000000 029000e0
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc00d40 ffc0ffff f000040c
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc00d40 ffc0ffff f000040c
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc00d60 ffc00000 00000000 24953000
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc00d60 ffc00000 00000000 24953000
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc01140 ffc0ffff f0000410
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc01140 ffc0ffff f0000410
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc01160 ffc00000 00000000 502f0010
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc01160 ffc00000 00000000 502f0010
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc01540 ffc0ffff f0000400
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc01540 ffc0ffff f0000400
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc01560 ffc00000 00000000 56a50404
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc01560 ffc00000 00000000 56a50404
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc01940 ffc0ffff f0000414
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc01940 ffc0ffff f0000414
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc01960 ffc00000 00000000 32c90300
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc01960 ffc00000 00000000 32c90300
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc01d40 ffc0ffff f0000418
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc01d40 ffc0ffff f0000418
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc01d60 ffc00000 00000000 4c000003
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc01d60 ffc00000 00000000 4c000003
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc02140 ffc0ffff f000041c
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc02140 ffc0ffff f000041c
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc02160 ffc00000 00000000 02000081
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc02160 ffc00000 00000000 02000081
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc02540 ffc0ffff f0000424
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc02540 ffc0ffff f0000424
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc02560 ffc00000 00000000 ab030600
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc02560 ffc00000 00000000 ab030600
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc02940 ffc0ffff f0000420
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc02940 ffc0ffff f0000420
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc02960 ffc00000 00000000 c083000c
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc02960 ffc00000 00000000 c083000c
Jan 15 13:10:11 x30 kernel: ieee1394: NodeMgr: raw=0xe0009002 irmc=1 cmc=1 isc=1 bmc=0 pmc=0 cyc_clk_acc=0 max_rec=1024 gen=0 lspd=2
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc02d40 ffc0ffff f0000400
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc02d40 ffc0ffff f0000400
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc02d60 ffc00000 00000000 56a50404
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc02d60 ffc00000 00000000 56a50404
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc03140 ffc0ffff f0000414
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc03140 ffc0ffff f0000414
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc03160 ffc00000 00000000 32c90300
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc03160 ffc00000 00000000 32c90300
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc03540 ffc0ffff f0000418
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc03540 ffc0ffff f0000418
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc03560 ffc00000 00000000 4c000003
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc03560 ffc00000 00000000 4c000003
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc03940 ffc0ffff f000041c
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc03940 ffc0ffff f000041c
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc03960 ffc00000 00000000 02000081
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc03960 ffc00000 00000000 02000081
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc03d40 ffc0ffff f0000424
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc03d40 ffc0ffff f0000424
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc03d60 ffc00000 00000000 ab030600
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc03d60 ffc00000 00000000 ab030600
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc04140 ffc0ffff f0000428
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc04140 ffc0ffff f0000428
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc04160 ffc00000 00000000 00000000
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc04160 ffc00000 00000000 00000000
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc04540 ffc0ffff f000042c
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc04540 ffc0ffff f000042c
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc04560 ffc00000 00000000 00000000
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc04560 ffc00000 00000000 00000000
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc04940 ffc0ffff f0000430
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc04940 ffc0ffff f0000430
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc04960 ffc00000 00000000 756e694c
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc04960 ffc00000 00000000 756e694c
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc04d40 ffc0ffff f0000434
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc04d40 ffc0ffff f0000434
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc04d60 ffc00000 00000000 484f2078
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc04d60 ffc00000 00000000 484f2078
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc05140 ffc0ffff f0000438
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc05140 ffc0ffff f0000438
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc05160 ffc00000 00000000 312d4943
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc05160 ffc00000 00000000 312d4943
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc05540 ffc0ffff f000043c
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc05540 ffc0ffff f000043c
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc05560 ffc00000 00000000 00343933
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc05560 ffc00000 00000000 00343933
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc05940 ffc0ffff f0000420
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc05940 ffc0ffff f0000420
Jan 15 13:10:11 x30 kernel: ieee1394: send packet local: ffc05960 ffc00000 00000000 c083000c
Jan 15 13:10:11 x30 kernel: ieee1394: received packet: ffc05960 ffc00000 00000000 c083000c
Jan 15 13:10:11 x30 kernel: ieee1394: vendor_id=0x00004c [Linux OHCI-1394], capabilities=0x0083c0
Jan 15 13:10:11 x30 kernel: ieee1394: Host added: ID:BUS[00:1023]  GUID[0030952410002f50]  [NEC CORPORATION] (Linux OHCI-1394)

--=-PdBmfdxO8D024vy6hdNA--




