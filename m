Message-ID: <47B982DF.6020506@joow.be>
Date: Mon, 18 Feb 2008 14:06:39 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: iso transmit reliability
References: <47B8AC27.7000600@joow.be> <47B8B4D3.7020901@s5r6.in-berlin.de>
	<47B94261.3060202@joow.be> <47B95482.80108@s5r6.in-berlin.de>
	<47B96428.8080503@joow.be> <47B96D7B.20106@s5r6.in-berlin.de>
In-Reply-To: <47B96D7B.20106@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Pieter Palmers wrote:
>> The cardbus/pci-express cards are not shown since I don't have them 
>> available here. If I recall correctly, the pci-express card adds a 
>> PCIe-PCI bridge and after that the 1394 controller.
> 
> Yes, the 1394 part of the XIO2200 is a PCI device behind the PCIe-to-PCI
> bridge of the XIO2200.
> 
>> The NEC cardbus card 
>> shows up as a child of the "01.0  O2 Micro, Inc. Cardbus bridge".
> 
> In theory, the NEC card should be affected by all of the problems that
> the O2 Micro 1394 controller is facing then.  OTOH different controllers
> may react differently on whatever unexpected conditions.
> 
>> I also tried to reproduce this on the juju stack, but I couldn't get my 
>> test program running... maybe someone with a working juju stack can try it?
> 
> You mean someone with a time machine? ;-)
whatever the name of the 'new' stack might be atm.

> 
> I shall try your test program eventually with both stacks.  My current
> main PC is very similar to yours (a PCIe mainboard with PCI 1394a
> onboard controller behind PCIe-to-PCI bridge, PCIe 1394b card with PCI
> controller behind TI XIO2000 PCIe-to-PCI bridge, and a PCI CardBus
> adapter which necessarily also sits behind the mainboard's PCIe-to-PCI
> bridge).  Controllers are from NEC, TI, VIA, and on another PC from
> Agere.  I can also try it on one or two older PCs with single PCI local
> bus based mainboards.

That would be good. I start seeing problems starting from approx 50 
buffers of approx 1200 bytes/packet. If you use 100 buffers of 2000 
bytes/packet, it should fail almost instantly.

Greets,

Pieter



