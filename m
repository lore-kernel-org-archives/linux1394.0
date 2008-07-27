Message-ID: <488C4053.6020402@s5r6.in-berlin.de>
Date: Sun, 27 Jul 2008 11:30:59 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 1394 not initialized on Gentoo
References: <b1d8b0a70807270032r61611509sea89d5bbe80859dc@mail.gmail.com>
In-Reply-To: <b1d8b0a70807270032r61611509sea89d5bbe80859dc@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Jircik <djircik@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Daniel Jircik wrote:
> MSI Mobo K9A2 CF 790X chipset  Quad Core
> Sabayon 3.5 (Gentoo)
> 4G ram
> Ohci1394 and ieee1394 not inialized at boot

(The card is based on VIA VT6306.)

[...]
>            CPU0       CPU1       CPU2       CPU3
>  19:          0          0         14       1467   IO-APIC-fasteoi ehci_hcd:usb1
>  21:          0          0          0          2   IO-APIC-fasteoi ohci1394

Hmm.  In an earlier report on kino-dev, you had:

|  19:          0          0          5       1529   IO-APIC-fasteoi 
ehci_hcd:usb1
|  20:          9       2359     629690  117967343   IO-APIC-fasteoi 
ohci1394
|  21:          3        535     177093   10148501   IO-APIC-fasteoi   bttv0

I assume you swapped slots or whatever, causing the interrupt line be 
changed from 20 to 21.

Also, in the former report the chip initialization went further to a 
point to cause the VT6306 to fire lots of interrupt events (though no 
usable ones to put the bus into a working state).

[...]
> /sys/bus/ieee1394/devices/:
> ff2584e39b078a2e  fw-host0

In the former report, the subsystem only had the device fw-host0.  The 
device ff2584e39b078a2e for the local node wasn't there.

> [    3.863952] ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[21] MMIO=[febff800-febfffff]  Max Packet=[256]  IR/IT contexts=[4/8]
> [    3.870933] ohci1394: fw-host0: Serial EEPROM has suspicious values, attempting to set max_packet_size to 512 bytes
> [    5.347042] ieee1394: Host added: ID:BUS[0-00:1023] GUID[ff2584e39b078a2e]

Hmm --- this "EEPROM has suspicious values" is new.  In the former report:

| [    3.865169] ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[20] 
MMIO=[febff800-febfffff]  Max Packet=[2048]  IR/IT contexts=[8/8]

I.e. "Max Packet" and "IR/IT contexts" from the earlier post were likely 
correctly reported by the card, while the current "Max Packet", "IR/IT 
contexts" (perhaps), and "GUID" are bogus.

I remembered right now that I have an unused PC with a working onboard 
VT6306 and a crappy, probably nonworking VT6306 PCI card standing around 
here... :-)  Somebody sent me this card a while ago to experiment with 
it but I haven't done much with it; also the said PC seems to have some 
problems with its PCI slot anyway.  So I switched this PC on and got for 
the onboard controller:

ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[5] 
MMIO=[ec103000-ec1037ff]  Max Packet=[2048]  IR/IT contexts=[8/8]
ieee1394: Host added: ID:BUS[1-00:1023]  GUID[00301bac00002ba4]

and for the junk PCI card:

ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[11] 
MMIO=[ec101000-ec1017ff]  Max Packet=[2]  IR/IT contexts=[4/8]
fw-host0: Serial EEPROM has suspicious values, attempting to set 
max_packet_size to 512 bytes
ieee1394: Host added: ID:BUS[0-00:1023]  GUID[001106000000e332]

A quick test of this card with two FireWire HDDs shows that they are 
recognized and accessible...  except that they are wrongly detected as 
FireWire 100 devices instead of FireWire 400.  Hence transfer rates are 
only 1/4 of what I get on the onboard controller.

The "EEPROM has suspicious values" issue is a long-known problem with 
some VT6306 controllers.  So far the experience was that simply 
overriding the "Max Packet" value is enough to get these cards working. 
Perhaps this is wrong and some cards need more than that.  Actually, in 
case of my card the so-called bus information block is wrong too; it 
notably contains a link speed value of S100 instead of S400, which is 
the reason why the FireWire disks were treated as S100 devices.

So, as you can see, your card is likely affected by a problem which has 
been known for several years already but whose cause and proper solution 
hasn't been discovered yet.  You should try to get this card exchanged 
for one from a different brand.  You may even have luck with a different 
card which is also based on VT6306 --- it should just be be from a 
different manufacturer (have a different board layout...).  Or did you 
already try a card of a different brand in this PC?  (I am not sure from 
your posts on kino-dev which combinations of motherboards and FireWire 
cards you already tried.)
-- 
Stefan Richter
-=====-==--- -=== ==-==
http://arcgraph.de/sr/



