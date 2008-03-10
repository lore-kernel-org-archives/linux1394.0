Date: Mon, 10 Mar 2008 12:11:33 +0100
From: Philippe De Muyter <phdm@localhost>
Subject: Re: optic fiber repeaters support status
Message-ID: <20080310111133.GA8401@netgate.macqel>
References: <20080309220225.GA3411@netgate.macqel>
	<47D460BB.8050705@php-site.de>
	<20080309221944.GA3863@netgate.macqel>
	<47D466A5.9000804@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <47D466A5.9000804@s5r6.in-berlin.de>
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Matthias =?iso-8859-1?Q?H=E4nel?= <matthias@php-site.de>, linux1394-devel@lists.sourceforge.net

Hi Stephan and Matthias,

Harware here is :
- an IIDC camera PointGrey DragonFly2 DR2-HIBW, powered by the firewire
connector:
- 2 GOF repeater 800 from unibrain (www.unibrain.com) model 2552 version 4.0
powered by AC/DC converters

I have tested with a Mac laptop, and I can see the images coming from the
camera through the repeaters without any problem.

When I connect the local repeater to my linux box instead of to the Mac laptop
I cannot get access to the camera, and the program trying to do that
is blocked until I unplug the repeater from the linux box.

On Sun, Mar 09, 2008 at 11:37:25PM +0100, Stefan Richter wrote:
> Philippe De Muyter wrote:
>> On Sun, Mar 09, 2008 at 11:12:11PM +0100, Matthias Hänel wrote:
>>> You probably need to adapt the arbitration gap count.
>>> It's actually not implemented by libdc or libraw... You will have to 
>>> write by raw1394_write some value
>>> acording to the IEEE standard.
>> When and where ? :)
>
> The ieee1394 drivers don't change the default (and maximum = safest) gap 
> count of 63, hence there should be no problem.
>
> Except if the camera itself implements bus manager and sets the gap count 
> based on a table.  That would be wrong if 1394b repeaters are present, 
> because the 1394a table is not suitable for the large repeater delays of 
> most or all 1394b PHYs.
>
> Philippe, does the camera act as bus manager?

I don't think so.  I did not even found the word 'manager' in its doc.

>
> If yes, try
> # echo p 0x003f0000 | firecontrol
>
> This should set the gap count back to 63.

I have done that. dmesg does not show any new message afterwards, but
firecontrol does give me the prompt back :(
I see :
	Command: p 0x003f0000
	send phy packet:
	00 3F 00 00
Nothing more

>
> An additional
> # echo br short | firecontrol
> should then motivate the ieee1394 stack to rescan the bus, although that 
> shouldn't be necessary to get coriander going.  Although it's hard to tell 
> what the camera would do _if_ it were a bus manager.  (Which I seriously 
> doubt, but then I am clueless regarding the capabilities of IIDC cameras.)

Actually I had done that before and dmesg said :
	ohci1394: fw-host0: Get PHY Reg timeout [0x013f8500/0x00000000/100]
	ohci1394: fw-host0: Set PHY Reg timeout [0x013f457f/0x00004000/100]

I do it again in another window and get :
	linux-3vfc:/home/sav # echo br short | ./firecontrol
	firecontrol 0.2
	Copyright (C) 2002-2007 by Manfred Weihs <mweihs@users.sourceforge.net>
	This software comes with absolutely no warranty.

	No adapter specified!
	successfully got handle
	current generation number (driver): 1
	1 card(s) found
	  nodes on bus:  4, card name: ohci1394
	using adapter 0
	found: 4 nodes on bus, local ID is 1, IRM is 1
	current generation number (adapter): 36

	entering command mode
	Type 'help' for more information!
	Command: successfully reset the bus (short bus reset)
	Command: reached EOF -> exit
	linux-3vfc:/home/sav #
dmesg says again :
	ohci1394: fw-host0: Get PHY Reg timeout [0x013f8500/0x00000000/100]
	ohci1394: fw-host0: Set PHY Reg timeout [0x013f457f/0x00004000/100]

I try to start coriander, but it just hangs without any message in dmesg.
The first firecontrol still hangs also.

I unplug the local repeater from the linux box.  firecontrol exits, coriander
still hangs and dmesg says :
	ohci1394: fw-host0: AT dma reset ctx=0, aborting transmission
	ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...

When I connect again the local repeater to the linux box, dmesg says :
	ohci1394: fw-host0: Runaway loop while stopping context: ...
	ohci1394: fw-host0: AT dma reset ctx=0, aborting transmission

I tried also to start gscanbus, but it just hangs when the repeaters are
are connected.

You'll find below all the ieee1394-related messages from dmesg before the
tests decribed above.  I do not remember what we had tried at that moment.

Philippe

dmesg excerpts :
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[16]  MMIO=[dae00000-dae007ff]  Max Packet=[2048]  IR/IT contexts=[8/8]
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[00b09d01006e5291]
ieee1394: Host added: ID:BUS[0-01:1023]  GUID[0030bd051503e313]
ieee1394: raw1394: /dev/raw1394 device initialized
video1394: Installed video1394 module
ieee1394: Node [0-01:1023] wants to release broadcast channel 31.  Ignoring.
ohci1394: fw-host0: AT dma reset ctx=0, aborting transmission
ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
ohci1394: fw-host0: AT dma reset ctx=0, aborting transmission
ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
ieee1394: unsolicited response packet received - no tlabel match
ohci1394: fw-host0: AT dma reset ctx=0, aborting transmission
ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[00b09d01006e5291]
ieee1394: Error parsing configrom for node 0-00:1023
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
ieee1394: Node resumed: ID:BUS[0-00:1023]  GUID[00b09d01006e5291]
ieee1394: Node [0-01:1023] wants to release broadcast channel 31.  Ignoring.
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[00b09d01006e528d]
ieee1394: Node changed: 0-00:1023 -> 0-03:1023
ieee1394: Node changed: 0-01:1023 -> 0-04:1023
ohci1394: fw-host0: Runaway loop while stopping context: ...
ohci1394: fw-host0: AT dma reset ctx=0, aborting transmission
ieee1394: Error parsing configrom for node 0-00:1023
ieee1394: Node changed: 0-04:1023 -> 0-01:1023
ieee1394: Node suspended: ID:BUS[0-03:1023]  GUID[00b09d01006e5291]
ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[00b09d01006e528d]
ohci1394: fw-host0: AT dma reset ctx=0, aborting transmission
ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ohci1394: fw-host0: AT dma reset ctx=0, aborting transmission
ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
ieee1394: Node changed: 0-00:1023 -> 0-02:1023
ieee1394: Error parsing configrom for node 0-00:1023
ieee1394: Node changed: 0-02:1023 -> 0-03:1023
ieee1394: Node changed: 0-03:1023 -> 0-02:1023
ieee1394: Error parsing configrom for node 0-02:1023
ieee1394: Node changed: 0-02:1023 -> 0-03:1023
ieee1394: Node changed: 0-00:1023 -> 0-02:1023
ieee1394: Node resumed: ID:BUS[0-02:1023]  GUID[00b09d01006e528d]
ieee1394: Node changed: 0-03:1023 -> 0-02:1023
ieee1394: Node suspended: ID:BUS[0-02:1023]  GUID[00b09d01006e528d]
ieee1394: Error parsing configrom for node 0-00:1023
ieee1394: Node changed: 0-02:1023 -> 0-03:1023
ieee1394: Node changed: 0-02:1023 -> 0-00:1023
ieee1394: Node resumed: ID:BUS[0-00:1023]  GUID[00b09d01006e528d]
ieee1394: Node changed: 0-03:1023 -> 0-00:1023
ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[00b09d01006e528d]
ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
ohci1394: fw-host0: Get PHY Reg timeout [0x01bf8100/0x00000000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0x01bf41ff/0x00004000/100]
ohci1394: fw-host0: AT dma reset ctx=0, aborting transmission
ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
ohci1394: fw-host0: AT dma reset ctx=0, aborting transmission
ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
ohci1394: fw-host0: Get PHY Reg timeout [0x013f8100/0x00000000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0x013f41ff/0x00004000/100]
ohci1394: fw-host0: AT dma reset ctx=0, aborting transmission
ohci1394: fw-host0: Get PHY Reg timeout [0x013f8500/0x00000000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0x013f457f/0x00004000/100]



