From: Olaf Hering <olh@suse.de>
Subject: Re: static 2.4.21-rc1-cset-1.1122-to-1.1137 oops
Message-ID: <20030426174447.GA5847@suse.de>
References: <20030426173207.GA5296@suse.de>
Mime-Version: 1.0
In-Reply-To: <20030426173207.GA5296@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 26 10:46:08 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

 On Sat, Apr 26, Olaf Hering wrote:

> >>NIP; c00c4d38 <initialize_merge_fn+80/148>   <=====
> Trace; c05ba140 <END_OF_CODE+37ca88/????>
> Trace; c00c65d4 <scan_scsis+78/4f8>
> Trace; c00bdf94 <scsi_register_host+2c4/3cc>
> Trace; c00be8c0 <scsi_register_module+44/58>
> Trace; c00e1d84 <sbp2_add_host+90/150>
> Trace; c00d6d94 <hpsb_register_highlevel+c0/118>
> Trace; c00e4270 <sbp2_module_init+44/ac>
> Trace; c01d1644 <do_initcalls+30/50>
> Trace; c01d1694 <do_basic_setup+30/40>
> Trace; c000397c <init+14/1ac>
> Trace; c00085e8 <arch_kernel_thread+2c/38>

ohci1394: $Rev: 896 $ Ben Collins <bcollins@debian.org>
PCI: Enabling device 01:00.0 (0014 -> 0016)
ohci1394_0: Unexpected PCI resource length of 1000!
ohci1394_0: Remapped memory spaces reg 0xc541e000
ohci1394_0: Soft reset finished
ohci1394_0: Iso contexts reg: 000000a8 implemented: 000000ff
ohci1394_0: 8 iso receive contexts available
ohci1394_0: Iso contexts reg: 00000098 implemented: 000000ff
ohci1394_0: 8 iso transmit contexts available
ohci1394_0: GUID: 00601d00:000000dd
ohci1394_0: Receive DMA ctx=0 initialized
ohci1394_0: Receive DMA ctx=0 initialized
ohci1394_0: Transmit DMA ctx=0 initialized
ohci1394_0: Transmit DMA ctx=1 initialized
ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[24]  MMIO=[80801000-808017ff]  Max Packet=[2048]
ohci1394_0: request csr_rom address: c064c000
ohci1394_0: IntEvent: 00020010
ohci1394_0: irq_handler: Bus reset requested
ohci1394_0: Cancel request received
ohci1394_0: Got RQPkt interrupt status=0x00008409
ohci1394_0: IntEvent: 00010000
ohci1394_0: SelfID interrupt received (phyid 0, root)
ohci1394_0: SelfID packet 0x807f8c56 received
ieee1394: Including SelfID 0x807f8c56
ohci1394_0: SelfID for this node is 0x807f8c56
ohci1394_0: SelfID complete
ohci1394_0: PhyReqFilter=ffffffffffffffff

ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC0 node_id: 0xFFC0
ohci1394_0: Single packet rcv'd
scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
Serial port locked ON by debugger !
vector: 300 at pc = c00c4d38 (T initialize_merge_fn+0x80), lr = c00c65d4 (T scan_scsis+0x78)
msr = 9030, sp = c05e5d60 [c05e5cb0]
dar = 40, dsisr = 40000000
current = c05e4000, pid = 1, comm = swapper
mon> 

-- 
USB is for mice, FireWire is for men!



