Date: Sat, 30 Apr 2011 15:16:40 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Bug in recent ohci_set_config_rom implementations
Message-ID: <20110430151640.6f299d63@stein>
In-Reply-To: <20110430132424.02166e71@stein>
References: <CD6504A2-9028-40AD-B185-87D1C4974955@mhlabs.com>
	<20110430132424.02166e71@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

On Apr 30 Stefan Richter wrote:
> On Apr 30 B.J. Buchalter wrote:
[in static int ohci_set_config_rom()]
> > +       if (old_next_config_rom != NULL)  
> > +               dma_free_coherent(ohci->card.device, CONFIG_ROM_SIZE,
> > +                                 old_next_config_rom, old_next_config_rom_bus);
> 
> Alas this is not save at this point.
[...]
> As soon as you wrote the memory buffer address into OHCI1394_ConfigROMmap,
> you need to work with the assumption that the OHCI is reading in that
> area from now on, since a bus reset could happen any time.
> 
> Which means that bus_reset_tasklet is the only point (besides pci_remove)
> at which a buffer that was announced by reg_write(ohci,
> OHCI1394_ConfigROMmap, ...) can be deallocated.
[...]
> Instead of two buffers, we could work with a linked list of arbitrary many
> buffers.
> 
> But that would still live the ENOMEM condition to be handled.
> 
> I wonder, can we come up with a scheme that works with a fixed number of
> buffers that were preallocated in pci_probe?

Perhaps two buffers are really all that we need.

First, a recapitulation of the problem.  Somebody correct me if my picture
is wrong.

  - OHCI controllers respond to external quadlet read requests to
    rom[0...4] (i.e. the ROM header and bus info block) autonomously
    without DMA, based on certain register contents.

  - Block read requests anywhere within rom[0...255] and quadlet read
    requests within rom[5...255] on the other hand are responded to by
    means of physical DMA, backed by a RAM buffer.

  - That RAM buffer will also be used by the OHCI controller to refresh its
    rom[0] and rom[2] cache when a bus reset happens.

  - With OHCI's ConfigROMmapNext shadow register and with the CPU treating
    a Config ROM DMA buffer as "write before MMIO write to ConfigROMmap,
    but not after", consistency of the the autonomous rom[0...4] region
    and the physical DMA backed rom[0...255] region and --- as far as
    other 1394 nodes can tell --- immutability of rom[0...255] within a
    single bus generation are guaranteed.  In theory.

  - In practice, the automatic rom[0,2] update is broken because
    controllers may get the endianess wrong.  Hence, we need to deviate
    from the "do not write to the RAM buffer anymore after announcement to
    ConfigROMmap" policy and rewrite at least rom[0] in the RAM and the
    rom[0,2] backing MMIO registers of the controller sometime soon after
    self-ID-complete event.

This last trick depends on external nodes ignoring rom[1...255] as long
as rom[0] == 0.  This is mandated by IEEE 1212.

If we additionally assume that OHCI controllers won't be caching anything
from the RAM buffer across a ConfigROMheader MMIO write, we can actually
rewrite anything in the RAM buffer not only until ConfigROMmap write, but
even until BusOptions/ ConfigROMheader/ rom[0] write.

With that assumption, we only need two buffers which can be allocated by
pci_probe and deallocated by pci_remove.  Don't we?
-- 
Stefan Richter
-=====-==-== -=-- ====-
http://arcgraph.de/sr/



