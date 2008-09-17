Message-ID: <48D10A3E.80506@s5r6.in-berlin.de>
Date: Wed, 17 Sep 2008 15:46:38 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 3/3] firewire: Consolidate packet-per-buffer payloads
References: <1219726887.9741.32.camel@pisces.mit.edu>	<48CB7A60.3080506@s5r6.in-berlin.de>	<1221325864.3323.3.camel@pisces.mit.edu>	<tkrat.2eedbb9259a61414@s5r6.in-berlin.de>	<tkrat.aa8558dbdb641280@s5r6.in-berlin.de>	<1221348310.3323.20.camel@pisces.mit.edu>	<48CCCDEB.2080405@s5r6.in-berlin.de>	<1221451728.3323.50.camel@pisces.mit.edu>	<48CF6C19.2030304@s5r6.in-berlin.de>
	<20080917122339.2755.qmail@stuge.se>
In-Reply-To: <20080917122339.2755.qmail@stuge.se>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Peter Stuge wrote:
> Stefan Richter wrote:
>> If there is no notable benefit of dual-buffer mode, then it should
>> be removed.
> 
> The benefit AIUI is lower latency between each frame grabbed.
> 
> Or is the double buffering rather on DIF level? Or somewhere in
> between? My wish is for DV frame 2 to be going into the kernel
> back-to-back with frame 1 while userspace is processing frame 1.
> 
> Compare USB, where many URBs can be queued by userspace, leading to
> higher throughput (and lower latency) than when userspace does one
> synchronous request at a time. (Because of the scheduling design of
> USB.)

Maybe here is a misunderstanding of what dual-buffer IR DMA does.  All 
IR DMA modes allow new packets to be written to main memory while the 
CPU processes old packets.  (Subject to the hardware restrictions of 
concurrent memory accesses of course.)  The specialty of dual-buffer IR 
DMA is that the controller splits each packet into two parts before 
writing it to memory.  The parts are written to separate buffers.  This 
is useful to store data payload separately from headers (e.g. IEEE 1394 
isochronous packet header and/or CIP header).

The long story:

OHCI-1394 v1.0 offers two different isochronous receive DMA modes:

   - Packet-per-buffer DMA programs consist of buffer descriptors
     (basically a linked list of memory pointers) which point to a
     series of buffers.  Each received packet from a specified iso
     channel --- or from any channel in multichannel mode --- is
     placed into one buffer, and the next packet in the next buffer.

     Each buffer may consist of multiple disjoint memory regions.
     Each buffer should be big enough for the biggest packet expected,
     otherwise the controller will discard trailing parts of a too big
     packet.

   - Buffer-fill DMA programs consist of descriptors which point to
     a single buffer, typically consisting of multiple memory regions.
     All received packets from a specified iso channel --- or from any
     channel if in multichannel mode --- is placed one after another
     into this single buffer.

OHCI-1394 v1.1 added dual-buffer mode:

   - Dual-buffer DMA programs are similar to buffer-fill DMA, except
     that the descriptors provide pointers to two buffers.  Both
     buffers typically consist of multiple memory regions.  All received
     packets from a specified iso channel (multichannel mode is not
     available together with dual-buffer) is split by the controller
     into two parts.  The first part has a fixed size, specified in the
     descriptors, and is written to the first buffer.  The second part
     of a packet (the rest of the packet) is written to the second
     buffer.  The packet parts are placed one after the other into
     the buffers.

The obvious benefit of dual-buffer mode is that protocol- or 
format-specific packet headers can be separated from the actual payload 
of each packet.

All of the three IR DMA modes have the option whether to include or 
discard the standard 4-byte IEEE 1394 isochronous packet header (and an 
OHCI-specific 4-byte packet trailer).

Packet-per-buffer mode differs from the other two modes as there will be 
gaps in memory after each packet (unless the buffer sizes were chosen 
according to packet sizes, which is impossible with stream formats with 
variable packet sizes).

All of the DMA modes allow the CPU to add new descriptors to a DMA 
program on the fly.  Ideally, new buffers are allocated (or recycled 
from a pool or from a ring buffer) and respectively new descriptors are 
appended to the existing chain of descriptors before the controller 
reached the end of the buffer(s).

At any time, the CPU can check which descriptors have already been 
processed by the controller and can process buffers and recycle buffers 
and descriptors accordingly.

>> payload concatenation by means of dual-buffer .. only .. with OHCI 1.1
> 
> Is FW-323 1.1? I don't have it online ATM, but can check later. (I
> suppose it'll be in the PCI prog-if?)
> 
> If it's 1.1 I'm fine with this requirement. :)

Agere FW323 and some (or all?) other Agere controllers can be programmed 
by the board manufacturer(?) to work in OHCI 1.1 mode or OHCI 1.0 mode.

My Apple Mac mini has its FW323 dumbed down to OHCI 1.0.

This is similar to VIA VT6307 and some other VIA controllers which (1.) 
can be programmed by the board's EEPROM to configure themselves as OHCI 
1.0 or OHCI 1.1 chips and (2.) sadly are very often sold crippled to 
OHCI 1.0 for reasons that escape me.  Compatibility with an obscure old 
operating system perhaps?  Well, in case of Apple boards, the most 
plausible reason is carelessness of the board designers/implementers.
-- 
Stefan Richter
-=====-==--- =--= =---=
http://arcgraph.de/sr/



