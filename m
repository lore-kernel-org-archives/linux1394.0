Message-ID: <2904.192.91.147.34.1112310835.squirrel@192.91.147.34>
In-Reply-To: <20050329202049.GL23313@phunnypharm.org>
References: <19582.192.91.147.36.1112109556.squirrel@192.91.147.36>
    <1112122427.7631.19.camel@kino.dennedy.org>
    <43825.192.91.147.36.1112127318.squirrel@192.91.147.36>
    <20050329202049.GL23313@phunnypharm.org>
Subject: Re: How to debug device with 'Error parsing configrom' error?
From: "Brian Wagener" <brian@forceconstant.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 31 15:14:35 2005
Content-Type: text/plain;charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I installed kernel 2.6.11 and I get the same error.  Below is the debug,
what should I look at?

Mar 31 20:26:29 fileserver kernel: ohci1394: fw-host0: IntEvent: 00020010
Mar 31 20:26:29 fileserver kernel: ohci1394: fw-host0: irq_handler: Bus
reset requested
Mar 31 20:26:29 fileserver kernel: ohci1394: fw-host0: Cancel request
received
Mar 31 20:26:29 fileserver kernel: ohci1394: fw-host0: Got RQPkt interrupt
status=0x00008409
Mar 31 20:26:29 fileserver kernel: ohci1394: fw-host0: Single packet rcv'd
Mar 31 20:26:29 fileserver kernel: ohci1394: fw-host0: Single packet rcv'd
Mar 31 20:26:29 fileserver kernel: ohci1394: fw-host0: IntEvent: 00010000
Mar 31 20:26:29 fileserver kernel: ohci1394: fw-host0: SelfID interrupt
received (phyid 1, root)
Mar 31 20:26:29 fileserver kernel: ohci1394: fw-host0: SelfID packet
0x803f8c66 received
Mar 31 20:26:29 fileserver kernel: ohci1394: fw-host0: SelfID packet
0x817f8cd0 received
Mar 31 20:26:29 fileserver kernel: ohci1394: fw-host0: SelfID for this
node is 0x817f8cd0
Mar 31 20:26:29 fileserver kernel: ohci1394: fw-host0: SelfID complete
Mar 31 20:26:29 fileserver kernel: ohci1394: fw-host0:
PhyReqFilter=ffffffffffffffff
Mar 31 20:26:29 fileserver kernel: ohci1394: fw-host0: Cycle master enabled
Mar 31 20:26:31 fileserver kernel: ohci1394: fw-host0: Inserting packet
for node 0-63:1023, tlabel=1, tcode=0x0, speed=0
Mar 31 20:26:31 fileserver kernel: ohci1394: fw-host0: Starting transmit
DMA ctx=0
Mar 31 20:26:31 fileserver kernel: ohci1394: fw-host0: IntEvent: 00000001
Mar 31 20:26:31 fileserver kernel: ohci1394: fw-host0: Got reqTxComplete
interrupt status=0x00008011
Mar 31 20:26:31 fileserver kernel: ohci1394: fw-host0: Packet sent to node
63 tcode=0x0 tLabel=0x01 ack=0x11 spd=0 data=0x1F0000C0 ctx=0
Mar 31 20:26:31 fileserver kernel: ohci1394: fw-host0: Inserting packet
for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
Mar 31 20:26:31 fileserver kernel: ohci1394: fw-host0: Waking transmit DMA
ctx=0
Mar 31 20:26:31 fileserver kernel: ohci1394: fw-host0: IntEvent: 00000001
Mar 31 20:26:31 fileserver kernel: ohci1394: fw-host0: Got reqTxComplete
interrupt status=0x00008011
Mar 31 20:26:31 fileserver kernel: ohci1394: fw-host0: Packet sent to node
0 tcode=0xE tLabel=0x00 ack=0x11 spd=0 data=0x00000000 ctx=0
Mar 31 20:26:35 fileserver kernel: ohci1394: fw-host0: IntEvent: 00020010
Mar 31 20:26:35 fileserver kernel: ohci1394: fw-host0: irq_handler: Bus
reset requested
Mar 31 20:26:35 fileserver kernel: ohci1394: fw-host0: Cancel request
received
Mar 31 20:26:35 fileserver kernel: ohci1394: fw-host0: Got RQPkt interrupt
status=0x00008409
Mar 31 20:26:35 fileserver kernel: ohci1394: fw-host0: IntEvent: 00010000
Mar 31 20:26:35 fileserver kernel: ohci1394: fw-host0: SelfID interrupt
received (phyid 0, root)
Mar 31 20:26:35 fileserver kernel: ohci1394: fw-host0: SelfID packet
0x807f8c52 received
Mar 31 20:26:35 fileserver kernel: ohci1394: fw-host0: SelfID for this
node is 0x807f8c52
Mar 31 20:26:35 fileserver kernel: ohci1394: fw-host0: SelfID complete
Mar 31 20:26:35 fileserver kernel: ohci1394: fw-host0:
PhyReqFilter=ffffffffffffffff
Mar 31 20:26:35 fileserver kernel: ohci1394: fw-host0: Single packet rcv'd
Mar 31 20:26:35 fileserver kernel: ohci1394: fw-host0: Inserting packet
for node 0-63:1023, tlabel=2, tcode=0x0, speed=0
Mar 31 20:26:35 fileserver kernel: ohci1394: fw-host0: Starting transmit
DMA ctx=0
Mar 31 20:26:35 fileserver kernel: ohci1394: fw-host0: IntEvent: 00000001
Mar 31 20:26:35 fileserver kernel: ohci1394: fw-host0: Got reqTxComplete
interrupt status=0x00008011
Mar 31 20:26:35 fileserver kernel: ohci1394: fw-host0: Packet sent to node
63 tcode=0x0 tLabel=0x02 ack=0x11 spd=0 data=0x1F0000C0 ctx=0
Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: IntEvent: 00020010
Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: irq_handler: Bus
reset requested
Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: Cancel request
received
Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: Got RQPkt interrupt
status=0x00008409
Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: Single packet rcv'd
Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: Single packet rcv'd
Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: IntEvent: 00010000
Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: SelfID interrupt
received (phyid 2, root)
Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: SelfID packet
0x807f8182 received
Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: SelfID packet
0x813f8ce4 received
Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: SelfID packet
0x827f8cd0 received
Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: SelfID for this
node is 0x827f8cd0
Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: SelfID complete
Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0:
PhyReqFilter=ffffffffffffffff
Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: Cycle master enabled
Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: Inserting packet
for node 0-00:1023, tlabel=12, tcode=0x4, speed=2
Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: Starting transmit
DMA ctx=0
Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: IntEvent: 00000001
Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: Got reqTxComplete
interrupt status=0x00008054
Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: Packet sent to node
0 tcode=0x4 tLabel=0x0C ack=0x14 spd=2 data=0x00000000 ctx=0
Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: Inserting packet
for node 0-00:1023, tlabel=13, tcode=0x4, speed=2
Mar 31 20:26:38 fileserver kernel: ohci1394: fw-host0: Waking transmit DMA
ctx=0
Mar 31 20:26:38 fileserver kernel: ohci1394: fw-host0: IntEvent: 00000001
Mar 31 20:26:38 fileserver kernel: ohci1394: fw-host0: Got reqTxComplete
interrupt status=0x00008054
Mar 31 20:26:38 fileserver kernel: ohci1394: fw-host0: Packet sent to node
0 tcode=0x4 tLabel=0x0D ack=0x14 spd=2 data=0x00000000 ctx=0
Mar 31 20:26:38 fileserver kernel: ohci1394: fw-host0: Inserting packet
for node 0-00:1023, tlabel=14, tcode=0x4, speed=2
Mar 31 20:26:38 fileserver kernel: ohci1394: fw-host0: Waking transmit DMA
ctx=0
Mar 31 20:26:38 fileserver kernel: ohci1394: fw-host0: IntEvent: 00000001
Mar 31 20:26:38 fileserver kernel: ohci1394: fw-host0: Got reqTxComplete
interrupt status=0x00008054
Mar 31 20:26:38 fileserver kernel: ohci1394: fw-host0: Packet sent to node
0 tcode=0x4 tLabel=0x0E ack=0x14 spd=2 data=0x00000000 ctx=0
Mar 31 20:26:38 fileserver kernel: ieee1394: Error parsing configrom for
node 0-00:1023
Mar 31 20:26:38 fileserver kernel: ohci1394: fw-host0: Inserting packet
for node 0-63:1023, tlabel=3, tcode=0x0, speed=0
Mar 31 20:26:38 fileserver kernel: ohci1394: fw-host0: Waking transmit DMA
ctx=0
Mar 31 20:26:38 fileserver kernel: ohci1394: fw-host0: IntEvent: 00000001
Mar 31 20:26:38 fileserver kernel: ohci1394: fw-host0: Got reqTxComplete
interrupt status=0x00008011
Mar 31 20:26:38 fileserver kernel: ohci1394: fw-host0: Packet sent to node
63 tcode=0x0 tLabel=0x03 ack=0x11 spd=0 data=0x1F0000C0 ctx=0
Mar 31 20:26:38 fileserver kernel: ohci1394: fw-host0: Inserting packet
for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
Mar 31 20:26:38 fileserver kernel: ohci1394: fw-host0: Waking transmit DMA
ctx=0
Mar 31 20:26:38 fileserver kernel: ohci1394: fw-host0: IntEvent: 00000001
Mar 31 20:26:38 fileserver kernel: ohci1394: fw-host0: Got reqTxComplete
interrupt status=0x00008011
Mar 31 20:26:38 fileserver kernel: ohci1394: fw-host0: Packet sent to node
0 tcode=0xE tLabel=0x00 ack=0x11 spd=0 data=0x00000000 ctx=0
Mar 31 20:26:40 fileserver kernel: ohci1394: fw-host0: IntEvent: 00020010
Mar 31 20:26:40 fileserver kernel: ohci1394: fw-host0: irq_handler: Bus
reset requested
Mar 31 20:26:40 fileserver kernel: ohci1394: fw-host0: Cancel request
received
Mar 31 20:26:40 fileserver kernel: ohci1394: fw-host0: Got RQPkt interrupt
status=0x00008409
Mar 31 20:26:40 fileserver kernel: ohci1394: fw-host0: IntEvent: 00010000
Mar 31 20:26:40 fileserver kernel: ohci1394: fw-host0: SelfID interrupt
received (phyid 0, root)
Mar 31 20:26:40 fileserver kernel: ohci1394: fw-host0: SelfID packet
0x807f8c52 received
Mar 31 20:26:40 fileserver kernel: ohci1394: fw-host0: SelfID for this
node is 0x807f8c52
Mar 31 20:26:40 fileserver kernel: ohci1394: fw-host0: SelfID complete
Mar 31 20:26:40 fileserver kernel: ohci1394: fw-host0:
PhyReqFilter=ffffffffffffffff
Mar 31 20:26:40 fileserver kernel: ohci1394: fw-host0: Single packet rcv'd
Mar 31 20:26:41 fileserver kernel: ohci1394: fw-host0: Inserting packet
for node 0-63:1023, tlabel=4, tcode=0x0, speed=0
Mar 31 20:26:41 fileserver kernel: ohci1394: fw-host0: Starting transmit
DMA ctx=0
Mar 31 20:26:41 fileserver kernel: ohci1394: fw-host0: IntEvent: 00000001
Mar 31 20:26:41 fileserver kernel: ohci1394: fw-host0: Got reqTxComplete
interrupt status=0x00008011
Mar 31 20:26:41 fileserver kernel: ohci1394: fw-host0: Packet sent to node
63 tcode=0x0 tLabel=0x04 ack=0x11 spd=0 data=0x1F0000C0 ctx=0


> Yes. Use 2.6.11. The 2.6.7 ieee1349 stack is really old.
>
> On Tue, Mar 29, 2005 at 03:15:18PM -0500, Brian Wagener wrote:
>> No I am not using a hub, and this is running on kernel 2.6.7 with same
>> ieee1394 version.  I will try rebuilding kernel with debug turned on.
>> Should I upgrade my kernel/ieee1394 version?
>> Thanks,
>> Brian
>>
>> > On Tue, 2005-03-29 at 10:19 -0500, Brian Wagener wrote:
>> >> I am working with some custom hardware, and currently get the
>> following
>> >> error "ieee1394: Error parsing configrom for node 0-00:1023", it is
>> >> possible the config rom of the device has some values not standard,
>> how
>> >> can I turn debug on to see what is wrong, or force it to work.
>> >
>> > First of all, do you have a hub? This is not unusual to see on hubs.
>> > Secondly, you enable verbose debugging for IEEE 1394 in the kernel
>> > config. In your next message, please indicate your kernel version and
>> > ieee1394 version if different than kernel.
>> >
>> >
>> >
>>
>>
>>
>>
>> -------------------------------------------------------
>> SF email is sponsored by - The IT Product Guide
>> Read honest & candid reviews on hundreds of IT Products from real users.
>> Discover which products truly live up to the hype. Start reading now.
>> http://ads.osdn.com/?ad_id=6595&alloc_id=14396&op=click
>> _______________________________________________
>> mailing list linux1394-devel@lists.sourceforge.net
>> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>
> --
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> WatchGuard - http://www.watchguard.com/
>
>
> -------------------------------------------------------
> SF email is sponsored by - The IT Product Guide
> Read honest & candid reviews on hundreds of IT Products from real users.
> Discover which products truly live up to the hype. Start reading now.
> http://ads.osdn.com/?ad_id=6595&alloc_id=14396&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>
>





