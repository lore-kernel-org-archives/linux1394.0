Date: Sat, 27 Feb 2010 13:03:17 +0100
From: "Matthias B." <msbREMOVE-THIS@winterdrache.de>
Subject: Re: Register access failure - please notify
	linux1394-devel@lists.sf.net
Message-ID: <20100227130317.0ac1fb37@ninja>
In-Reply-To: <4B81178D.1020501@s5r6.in-berlin.de>
References: <20100214230427.1d549380@ninja>
	<4B81178D.1020501@s5r6.in-berlin.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, 21 Feb 2010 12:22:53 +0100
Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:

> Matthias, how does "lspci -nnv" list your FireWire controller? 

# /sbin/lspci -nnv|grep -A 7 FireWire
04:00.0 FireWire (IEEE 1394) [0c00]: VIA Technologies, Inc. Device
[1106:3403] (prog-if 10 [OHCI]) Subsystem: Acer Incorporated [ALI]
Device [1025:0153] Flags: bus master, fast devsel, latency 0, IRQ 16
        Memory at fd9ff000 (64-bit, non-prefetchable) [size=2K]
        I/O ports at 9c00 [size=256]
        Capabilities: <access denied>
        Kernel driver in use: firewire_ohci


>  Are
> there other PCI devices (and drivers) which are on the same IRQ as the
> FireWire controller according to lspci and to /proc/interrupts?

Yes.

# /sbin/lspci -nnv|grep -B 2 -A 4 "IRQ 16"
02:00.0 VGA compatible controller [0300]: ATI Technologies Inc RV710
[Radeon HD 4350] [1002:954f] (prog-if 00 [VGA controller]) Subsystem:
PC Partner Limited Device [174b:e990] Flags: bus master, fast devsel,
latency 0, IRQ 16 Memory at e0000000 (64-bit, prefetchable) [size=256M]
        Memory at fdce0000 (64-bit, non-prefetchable) [size=64K]
        I/O ports at bc00 [size=256]
        [virtual] Expansion ROM at fdc00000 [disabled] [size=128K]
--
02:00.1 Audio device [0403]: ATI Technologies Inc R700 Audio Device
[Radeon HD 4000 Series] [1002:aa38] Subsystem: PC Partner Limited R700
Audio Device [Radeon HD 4000 Series] [174b:aa38] Flags: bus master,
fast devsel, latency 0, IRQ 16 Memory at fdcfc000 (64-bit,
non-prefetchable) [size=16K] Capabilities: <access denied>
        Kernel driver in use: HDA Intel

04:00.0 FireWire (IEEE 1394) [0c00]: VIA Technologies, Inc. Device
[1106:3403] (prog-if 10 [OHCI]) Subsystem: Acer Incorporated [ALI]
Device [1025:0153] Flags: bus master, fast devsel, latency 0, IRQ 16
        Memory at fd9ff000 (64-bit, non-prefetchable) [size=2K]
        I/O ports at 9c00 [size=256]
        Capabilities: <access denied>
        Kernel driver in use: firewire_ohci

# cat /proc/interrupts|grep 16
 16:          0         35   IO-APIC-fasteoi   firewire_ohci, HDA
Intel, radeon@pci:0000:02:00.0

> 
> If you make sure that firewire-ohci and ohci1394 are never loaded
> (i.e. are not statically built into the kernel image and are
> blacklisted in /etc/modprobe.conf or even deleted from
> /lib/modules/2.6.*/kernel/drivers/{firewire,ieee1394}/), would this
> make your system run stable?

I have built a minimal kernel a few days ago with only the bare
essentials to allow me to work and so far I've not had another lockup.
But they were not frequent enough to allow me to draw any conclusions,
yet. I'll have to observe at least for 1 or 2 weeks to be sure.

MSB

-- 
Bopomofo - It's not an insult! It's not a joke word!




