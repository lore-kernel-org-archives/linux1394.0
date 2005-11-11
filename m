From: Martin Drab <drab@kepler.fjfi.cvut.cz>
Subject: Re: ViPower VP-9009 FireWire to IDE cable recognition error
In-Reply-To: <4374F8C0.50905@s5r6.in-berlin.de>
Message-ID: <Pine.LNX.4.60.0511120256160.23821@kepler.fjfi.cvut.cz>
References: <Pine.LNX.4.60.0511111941590.20665@kepler.fjfi.cvut.cz>
 <4374F8C0.50905@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 11 18:21:01 2005
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, 11 Nov 2005, Stefan Richter wrote:

> Martin Drab wrote:
> > [   65.244051] ieee1394: sbp2: Error logging into SBP-2 device - login
> > timed-out
> 
> Sbp2 waits for the device to write a login response to the PC's memory. The
> most probable cause of a timeout here is that even though the device actually
> wrote the login response, sbp2 was not notified of the write operation. Don't
> ask me how that could happen. One thing to try is to swap the PC's FireWire
> card for a different model.

OK, so it seems to be host controller specific. I tried three different 
configurations. The previously reported one was a Kouwell KW-7004 (IEEE 
1394a/USB 2.0) CardBus controller:

--- lspci -vvv; lspci -vn -------------------------
02:00.4 FireWire (IEEE 1394): ALi Corporation M5253 P1394 OHCI 1.1 Controller (prog-if 10 [OHCI])
        Subsystem: ALi Corporation M5253 P1394 OHCI 1.1 Controller
        Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr- Stepping- SERR- FastB2B-
        Status: Cap+ 66Mhz+ UDF- FastB2B+ ParErr- DEVSEL=medium >TAbort- <TAbort- <MAbort- >SERR- <PERR-
        Latency: 64 (750ns max)
        Interrupt: pin C routed to IRQ 169
        Region 0: Memory at 0000000032002000 (32-bit, non-prefetchable) [size=2K]
        Expansion ROM at 0000000030000000 [disabled] [size=64K]
        Capabilities: <available only to root>

02:00.4 Class 0c00: 10b9:5253 (prog-if 10)
        Subsystem: 10b9:5253
        Flags: bus master, 66Mhz, medium devsel, latency 64, IRQ 169
        Memory at 0000000032002000 (32-bit, non-prefetchable) [size=2K]
        Expansion ROM at 0000000030000000 [disabled] [size=64K]
        Capabilities: <available only to root>
----------------------------------------------------

Then I tried anther notebook with integrated Ricoh R5C552 IEEE 1394 
controller and there it works OK. I also tried a FireWire on SB Audigy and 
there it works as well. (All three using the same kernel 2.6.14-git9.) So 
the problem seems to be with handling the Kouwell card.

I also tried to remove and reload the ohci1394 module, but it resulted 
into this:

[  529.991540] ieee1394: Node removed: ID:BUS[1-01:1023]  GUID[0090e6000000002e]
[  529.994296] ieee1394: Node removed: ID:BUS[1-00:1023]  GUID[0010100300002a25]
[  530.238416] ieee1394: Node removed: ID:BUS[0-00:1023]  GUID[000ae40407102ceb]
[  542.293782] ohci1394: $Rev: 1313 $ Ben Collins <bcollins@debian.org>
[  542.293917] ACPI: PCI Interrupt 0000:00:0b.2[C] -> GSI 19 (level, low) -> IRQ 185
[  542.373776] ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[185]  MMIO=[d0002000-d00027ff]  Max Packet=[2048]
[  542.380328] ACPI: PCI Interrupt 0000:02:00.4[C] -> GSI 17 (level, low) -> IRQ 169
[  542.463658] ohci1394: fw-host1: OHCI-1394 1.1 (PCI): IRQ=[169]  MMIO=[32002000-320027ff]  Max Packet=[2048]
[  543.498382] ieee1394: Host added: ID:BUS[0-00:1023]  GUID[000ae40407102ceb]
[  543.570711] eth1394: $Rev: 1312 $ Ben Collins <bcollins@debian.org>
[  543.571526] eth1394: eth1: IEEE-1394 IPv4 over 1394 Ethernet (fw-host0)
[  543.581174] eth1394: eth2: IEEE-1394 IPv4 over 1394 Ethernet (fw-host1)
[  543.726074] ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
[  544.550063] ieee1394: Error parsing configrom for node 1-00:1023
[  544.551874] ieee1394: Host added: ID:BUS[1-01:1023]  GUID[0090e6000000002e]

(Kouwell was the fw-host1 in this case.) What I see as a difference 
here is that the Kouwell card says OHCI-1394 1.1, while the Ricoh is 
OHCI-1394 1.0, but then again the SB Audigy FireWire also reports 
OHCI-1394 1.1, so that's probably not it.

Is there anything that can be done to fix the driver into accepting the 
login response? As I said, Windows accept it, so it must be 
driver-fixable. Does anybody have any idea what may be wrong?

Martin



