Subject: Re: Problems with nForce2 Firewire
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3E15BA58.9010404@t-online.de>
References: <3E15B195.9080200@t-online.de>
	 <20030103160503.GM10180@hopper.phunnypharm.org>
	 <3E15BA58.9010404@t-online.de>
Message-Id: <1041614672.19073.104.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan  3 09:35:08 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Deisenhofer <Johannes.Deisenhofer@t-online.de>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Another user on -user mailing list with an nforce2 board is reporting
the exact same problem. The problem is the cancel request received after
the bus reset halts the SelfID phase and linux1934 ends up with a zero
nodecount. There is a general problem bus reset and SelfID problem in
certain combinations of devices and the processing of putting them
online or offline, and we have not yet been able to solve it.

On Fri, 2003-01-03 at 11:29, Johannes Deisenhofer wrote:
> Ben Collins wrote:
> >>ohci1394: $Rev: 578 $ Ben Collins <bcollins@debian.org>
> > 
> > 
> > Pretty old. Use the latest code.
> > 
> 
> Fair enough.
> 
> I did the same thing with what should be a recent tarball from
> 
> http://www.linux1394.org/viewcvs/trunk/trunk.tar.gz?tarball=1&rev=733&root=Linux+IEEE-1394
> 
> BTW, the hardware should be O.K. it works with a certain other operating 
> system.
> 
> Here is the new log:
> 
> ohci1394: $Rev$ Ben Collins <bcollins@debian.org>
> ohci1394_0: Remapped memory spaces reg 0xe0a28000
> ohci1394_0: Soft reset finished
> ohci1394_0: Iso contexts reg: 000000a8 implemented: 0000000f
> ohci1394_0: 4 iso receive contexts available
> ohci1394_0: Iso contexts reg: 00000098 implemented: 0000000f
> ohci1394_0: 4 iso transmit contexts available
> ohci1394_0: GUID: 00e01800:000c5734
> ohci1394_0: Receive DMA ctx=0 initialized
> ohci1394_0: Receive DMA ctx=0 initialized
> ohci1394_0: Transmit DMA ctx=0 initialized
> ohci1394_0: Transmit DMA ctx=1 initialized
> ohci1394_0: Receive DMA ctx=0 initialized
> ohci1394_0: Transmit DMA ctx=0 initialized
> ohci1394_0: OHCI-1394 1.1 (PCI): IRQ=[12]  MMIO=[dd083000-dd0837ff]  Max 
> Packet=[2048]
> ohci1394_0: request csr_rom address: c389e000
> ohci1394_0: IntEvent: 00030010
> ohci1394_0: irq_handler: Bus reset requested
> ohci1394_0: Cancel request received
> ohci1394_0: Got RQPkt interrupt status=0x00008409
> ohci1394_0: SelfID interrupt received (phyid 1, root)
> ohci1394_0: SelfID packet 0x807f8460 received
> ieee1394: Including SelfID 0x60847f80
> ohci1394_0: SelfID packet 0x817f8872 received
> ieee1394: Including SelfID 0x72887f81
> ohci1394_0: SelfID for this node is 0x817f8872
> ohci1394_0: SelfID complete
> ohci1394_0: PhyReqFilter=0000000000000000
> 
> ieee1394: selfid_complete called with successful SelfID stage ... 
> irm_id: 0xFFC1 node_id
> 
> ohci1394_0: Cycle master enabled
> ohci1394_0: IntEvent: 00020000
> ohci1394_0: irq_handler: Bus reset requested
> ohci1394_0: Cancel request received
> ohci1394_0: Single packet rcv'd
> 
> 
> 
> -------------------------------------------------------
> This sf.net email is sponsored by:ThinkGeek
> Welcome to geek heaven.
> http://thinkgeek.com/sf
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Dan Dennedy <dan@dennedy.org>




