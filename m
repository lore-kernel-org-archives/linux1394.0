Message-ID: <404FA990.2030005@controlnet.com>
From: Mark Knecht <mknecht@controlnet.com>
MIME-Version: 1.0
Subject: Re: SB Audigy mp3 OK under 2.6
References: <200403102309.i2AN9Je5013278@einhorn.in-berlin.de>
In-Reply-To: <200403102309.i2AN9Je5013278@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 10 16:08:03 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> On 10 Mar, Mark Knecht wrote:
> 
>>Ben,
>>    I don't know if it actually works, but at least the problem where 
>>the SB is generating interrupts and throwing messages all the time seems 
>>to be gone under 2.6.3.
> 
> [...]
> 
>>ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[11] 
> 
> 
> Does it use that interrupt perhaps exclusively now or is it still
> a shared interrupt?

The SB OHCI adapter is still on a shared interrupt with USB and 
Ethernet. The interrupt count is increasing quite quickly over the 
course of abut 30 seconds, so possibly, or even likely, the SB is doing 
that and the problem is still there. gkrellm shows no Ethernet traffic 
right now, and I have no USB devices hooked up.

The kernel does not currently have verbose messaging compiled in, but in 
this same PCI slot configuration under 2.4.25 gkrellm and top showed a 
constant 5% CPU usage whereas 2.6.3 does not.

Probably the problem is still there but just not using so much CPU as it 
was under 2.4.25.

Or are these Iso interrupts?


mknecht@Gentoo2 mknecht $ su -
Password:
Gentoo2 root # cat /proc/interrupts
            CPU0
   0:    4849785          XT-PIC  timer
   1:      10312          XT-PIC  i8042
   2:          0          XT-PIC  cascade
   9:          0          XT-PIC  acpi, EMU10K1
  10:         20          XT-PIC  ohci1394
  11:   14556372          XT-PIC  uhci_hcd, uhci_hcd, ohci1394, eth0
  12:     154421          XT-PIC  i8042
  14:       7509          XT-PIC  ide0
  15:         20          XT-PIC  ide1
NMI:          0
ERR:          0

30 seconds later...

Gentoo2 root # cat /proc/interrupts
            CPU0
   0:    4894496          XT-PIC  timer
   1:      10324          XT-PIC  i8042
   2:          0          XT-PIC  cascade
   9:          0          XT-PIC  acpi, EMU10K1
  10:         20          XT-PIC  ohci1394
  11:   14690443          XT-PIC  uhci_hcd, uhci_hcd, ohci1394, eth0
  12:     154421          XT-PIC  i8042
  14:       7509          XT-PIC  ide0
  15:         20          XT-PIC  ide1
NMI:          0
ERR:          0
Gentoo2 root #


FYI - I think I found a way to load the OHCI driver for just the ADS 
card and not load it for the Sound Blaster.

/lib/modules/2.6.3-gentoo-r1/modules.pcimap

appears to communicate to Linux what PCI devices map to what drivers. 
The current (default setup looks like this:

# pci module         vendor     device     subvendor  subdevice  class 
     clas
s_mask driver_data
ohci1394             0xffffffff 0xffffffff 0xffffffff 0xffffffff 
0x000c0010 0xff
ffffff 0x0
pcilynx              0x0000104c 0x00008000 0xffffffff 0xffffffff 
0x00000000 0x00
000000 0x0

As you can see, the PCI Lynx is mapped to only 104c/8000, but it appears 
that the OHCI adapter is mapped to anything.

My suspicion is that I Can put 104c in the vendor ID column and it would 
map to only TI, and if I put the right device ID in it will map only to 
this TI chip.

I need to get the right Device number from the chip. I can do that by 
rebooting, or maybe using pcitweak or something.

- Mark




