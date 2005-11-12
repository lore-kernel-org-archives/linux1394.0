Message-ID: <4375B0D9.7020603@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ViPower VP-9009 FireWire to IDE cable recognition error
References: <Pine.LNX.4.60.0511111941590.20665@kepler.fjfi.cvut.cz> <4374F8C0.50905@s5r6.in-berlin.de> <Pine.LNX.4.60.0511120256160.23821@kepler.fjfi.cvut.cz>
In-Reply-To: <Pine.LNX.4.60.0511120256160.23821@kepler.fjfi.cvut.cz>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 12 01:11:01 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Martin Drab <drab@kepler.fjfi.cvut.cz>, linux1394-devel@lists.sourceforge.net
Cc: Virgil Smith <Virgil@Nomadics.com>, Xavier Otazu <xotazu@cvc.uab.es>

Martin Drab wrote to linux1394-devel:
>>> > [   65.244051] ieee1394: sbp2: Error logging into SBP-2 device - login
>>> > timed-out
...
> OK, so it seems to be host controller specific. I tried three different 
> configurations. The previously reported one was a Kouwell KW-7004 (IEEE 
> 1394a/USB 2.0) CardBus controller:
> 
> --- lspci -vvv; lspci -vn -------------------------
> 02:00.4 FireWire (IEEE 1394): ALi Corporation M5253 P1394 OHCI 1.1 Controller (prog-if 10 [OHCI])
>         Subsystem: ALi Corporation M5253 P1394 OHCI 1.1 Controller

We had some reports about the same failure with the same chip during the 
past few months.

> Then I tried anther notebook with integrated Ricoh R5C552 IEEE 1394 
> controller and there it works OK. I also tried a FireWire on SB Audigy and 
> there it works as well. (All three using the same kernel 2.6.14-git9.) So 
> the problem seems to be with handling the Kouwell card.
> 
> I also tried to remove and reload the ohci1394 module, but it resulted 
> into this:
> 
> [  529.991540] ieee1394: Node removed: ID:BUS[1-01:1023]  GUID[0090e6000000002e]
> [  529.994296] ieee1394: Node removed: ID:BUS[1-00:1023]  GUID[0010100300002a25]
> [  530.238416] ieee1394: Node removed: ID:BUS[0-00:1023]  GUID[000ae40407102ceb]
> [  542.293782] ohci1394: $Rev: 1313 $ Ben Collins <bcollins@debian.org>
> [  542.293917] ACPI: PCI Interrupt 0000:00:0b.2[C] -> GSI 19 (level, low) -> IRQ 185
> [  542.373776] ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[185]  MMIO=[d0002000-d00027ff]  Max Packet=[2048]
> [  542.380328] ACPI: PCI Interrupt 0000:02:00.4[C] -> GSI 17 (level, low) -> IRQ 169
> [  542.463658] ohci1394: fw-host1: OHCI-1394 1.1 (PCI): IRQ=[169]  MMIO=[32002000-320027ff]  Max Packet=[2048]
> [  543.498382] ieee1394: Host added: ID:BUS[0-00:1023]  GUID[000ae40407102ceb]
> [  543.570711] eth1394: $Rev: 1312 $ Ben Collins <bcollins@debian.org>
> [  543.571526] eth1394: eth1: IEEE-1394 IPv4 over 1394 Ethernet (fw-host0)
> [  543.581174] eth1394: eth2: IEEE-1394 IPv4 over 1394 Ethernet (fw-host1)
> [  543.726074] ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
> [  544.550063] ieee1394: Error parsing configrom for node 1-00:1023
> [  544.551874] ieee1394: Host added: ID:BUS[1-01:1023]  GUID[0090e6000000002e]
> 
> (Kouwell was the fw-host1 in this case.)

And node 1-00 was the VP-9009 I suppose. Well, reading the config ROM 
worked with the ALi based card before that. The "Error parsing 
configrom" may have been coincidence, or slowness of the VP-9009's 
firmware to react on this particular sequence.

> What I see as a difference 
> here is that the Kouwell card says OHCI-1394 1.1, while the Ricoh is 
> OHCI-1394 1.0, but then again the SB Audigy FireWire also reports 
> OHCI-1394 1.1, so that's probably not it.

No, that's not it.

> Is there anything that can be done to fix the driver into accepting the 
> login response? As I said, Windows accept it, so it must be 
> driver-fixable. Does anybody have any idea what may be wrong?

The cause is probably ohci1394 not setting up physical DMA properly, or 
at least not in the way the card expects. Or the card does not support 
phys DMA at all. The chip's data sheet or programming manual might help.

Check out Xavier Otazu's posts who found a successful workaround for 
Linux 2.4:
http://marc.theaimsgroup.com/?a=111810157400003
http://marc.theaimsgroup.com/?l=linux1394-user&m=112714970602477
http://marc.theaimsgroup.com/?l=linux1394-user&m=112808463009539
http://marc.theaimsgroup.com/?l=linux1394-user&m=112829261128855

Also see the previous discussion by Virgil Smith:
http://marc.theaimsgroup.com/?t=112662250300005
http://marc.theaimsgroup.com/?t=112674383300001
-- 
Stefan Richter
-=====-=-=-= =-== -==--
http://arcgraph.de/sr/



