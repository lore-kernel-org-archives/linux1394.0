Message-ID: <43F23D4C.2060303@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] sbp2: update 36byte inquiry workaround (fix compatibility
 regression)
References: <tkrat.5fb1b168e0d808fe@s5r6.in-berlin.de>	<43EE574D.50301@s5r6.in-berlin.de>	<17392.60453.542960.329839@fels.sger.harvard.edu>	<43F0FBA9.90500@s5r6.in-berlin.de> <17393.5791.721345.486171@fels.sger.harvard.edu>
In-Reply-To: <17393.5791.721345.486171@fels.sger.harvard.edu>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 14 12:30:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: andreas_plesch@harvard.edu
Cc: linux1394-devel@lists.sourceforge.net

Andreas Plesch wrote:
>>>>>>"Stefan" == Stefan Richter <stefanr@s5r6.in-berlin.de> writes:

(Please keep linux1394-devel Cc'd. You don't need to subscribe there; 
after all I dragged you into this... ;-)

>     Stefan> Thanks a lot for testing.
> 
>     Stefan> Whatever the problem is here, it is not caused by
>     Stefan> sbp2. What about the original kernel 2.6.14-gentoo-r5?
>     Stefan> What if you enable "excessive debugging output" for the
>     Stefan> 1394 drivers?  
> 
> Hm, I enabled excessive debugging output and reloaded the
> modules. ohci1394 is now much more verbose when loading but otherwise
> I cannot see anything which would indicate a problem except that I I
> cannot trigger any reaction from plugging in the DVD drive.

The log below looks like the drive is not recognized at the very lowest 
hardware level. Are you sure the hardware is intact? Do you have a last 
known good kernel around which you could boot into to check?

> echo "1" > /sys/bus/ieee1394/rescan also does not result in any kernel
> messages. Should it ?

This is a rather high-level functionality which lets Linux' generic 
device management look through all device abstractions which the 
ieee1394 base driver instantiated. This is only useful if ieee1394 was 
fully able to scan all 1394 devices but 1394 highlevel drivers (protocol 
drivers like sbp2, eth1394, video1394) were not already attached to the 
generic devices or were detached from them; both can only happen by 
manual intervention. Anyway, none of this is important here.

> Would it be advantageous to upgrade to 2.6.15 ?

I am quite certain this won't help, especially since you already tried 
the patchset which contains the only FireWire patch which brings devices 
to live which appear completely absent like in your log (patch 
"ieee1394: resume remote ports when starting a host (fixes device 
recognition)", available in 2.6.15, also in the patchset for 2.6.14 on 
my site.

> I could try the
> vanilla kernel.org kernel with the patch, I suppose, but in the
> end would like to use the gentoo patched kernel.

I have been told the Gentoo kernels are quite close to kernel.org's 
kernel. In particular I suppose they contain exactly the same 1394 
drivers as kernel.org's.

> Not sure what else to do, any suggestions ?
> 
> Andreas
> 
> 
> ohci1394: fw-host0: Remapped memory spaces reg 0xffffc2000025c000
> ohci1394: fw-host0: Soft reset finished
> ohci1394: fw-host0: Iso contexts reg: 000000a8 implemented: 0000000f
> ohci1394: fw-host0: Iso contexts reg: 00000098 implemented: 000000ff
> ohci1394: fw-host0: Receive DMA ctx=0 initialized
> ohci1394: fw-host0: Receive DMA ctx=0 initialized
> ohci1394: fw-host0: Transmit DMA ctx=0 initialized
> ohci1394: fw-host0: Transmit DMA ctx=1 initialized
> ohci1394: fw-host0: physUpperBoundOffset=00000000
> ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[217]  MMIO=[b0104000-b01047ff]  Max Packet=[2048]  IR/IT contexts=[4/8]
> ieee1394: CSR: setting expire to 25, HZ=250
> ohci1394: fw-host0: IntEvent: 00020010
> ohci1394: fw-host0: irq_handler: Bus reset requested
> ohci1394: fw-host0: Cancel request received
> ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
> ohci1394: fw-host0: Single packet rcv'd
> ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
> ohci1394: fw-host0: IntEvent: 00010000
> ohci1394: fw-host0: SelfID interrupt received (phyid 0, root)
> ohci1394: fw-host0: SelfID packet 0x807f8c52 received
> ieee1394: Including SelfID 0x528c7f80
> ohci1394: fw-host0: SelfID for this node is 0x807f8c52
> ohci1394: fw-host0: SelfID complete
> ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
> ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC0 node_id: 0xFFC0
> ieee1394: NodeMgr: Processing host reset for knodemgrd_0
> ieee1394: send packet at S100: 003c0000 ffc3ffff
> ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
> ohci1394: fw-host0: Starting transmit DMA ctx=0
> ohci1394: fw-host0: IntEvent: 00000001
> ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
> ohci1394: fw-host0: Packet sent to node 60 tcode=0xE tLabel=0 ack=0x11 spd=0 data=0x00000000 ctx=0
> ieee1394: send packet local: ffc00140 ffc0ffff f0000400
> ieee1394: received packet: ffc00140 ffc0ffff f0000400
> ieee1394: send packet local: ffc00160 ffc00000 00000000 a1190404
> ieee1394: received packet: ffc00160 ffc00000 00000000 a1190404
> ieee1394: send packet local: ffc00540 ffc0ffff f0000404
> ieee1394: received packet: ffc00540 ffc0ffff f0000404
> ieee1394: send packet local: ffc00560 ffc00000 00000000 34393331
> ieee1394: received packet: ffc00560 ffc00000 00000000 34393331
> ieee1394: send packet local: ffc00940 ffc0ffff f0000408
> ieee1394: received packet: ffc00940 ffc0ffff f0000408
> ieee1394: send packet local: ffc00960 ffc00000 00000000 32a264e0
> ieee1394: received packet: ffc00960 ffc00000 00000000 32a264e0
> ieee1394: send packet local: ffc00d40 ffc0ffff f000040c
> ieee1394: received packet: ffc00d40 ffc0ffff f000040c
> ieee1394: send packet local: ffc00d60 ffc00000 00000000 0081e000
> ieee1394: received packet: ffc00d60 ffc00000 00000000 0081e000
> ieee1394: send packet local: ffc01140 ffc0ffff f0000410
> ieee1394: received packet: ffc01140 ffc0ffff f0000410
> ieee1394: send packet local: ffc01160 ffc00000 00000000 5a7e2300
> ieee1394: received packet: ffc01160 ffc00000 00000000 5a7e2300
> ieee1394: send packet local: ffc01550 ffc0ffff f0000400 04000000
> ieee1394: received packet: ffc01550 ffc0ffff f0000400 04000000
> ieee1394: send packet local: ffc01570 ffc00000 00000000 04000000
> ieee1394: received packet: ffc01570 ffc00000 00000000 04000000
> ieee1394: NodeMgr: raw=0xe064a232 irmc=1 cmc=1 isc=1 bmc=0 pmc=0 cyc_clk_acc=100 max_rec=2048 max_rom=1024 gen=3 lspd=2
> ieee1394: Host added: ID:BUS[0-00:1023]  GUID[00e0810000237e5a]
> ieee1394: sbp2: sbp2_module_exit
> ieee1394: sbp2: sbp2_module_init
> ieee1394: sbp2: Driver forced to serialize I/O (serialize_io=1)
> ieee1394: sbp2: Try serialize_io=0 for better performance
> 


-- 
Stefan Richter
-=====-=-==- --=- -===-
http://arcgraph.de/sr/



