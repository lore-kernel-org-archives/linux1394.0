Date: Sat, 30 Apr 2011 13:24:24 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Bug in recent ohci_set_config_rom implementations
Message-ID: <20110430132424.02166e71@stein>
In-Reply-To: <CD6504A2-9028-40AD-B185-87D1C4974955@mhlabs.com>
References: <CD6504A2-9028-40AD-B185-87D1C4974955@mhlabs.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

On Apr 30 B.J. Buchalter wrote:
> I think that I have found a bug in the current implementation of ohci_set_config_rom().
[...]
> So, if user-space adds two or more unit directories in quick succession what happens is:
> 
> 	ioctl()
> 	...
> 	ohci_set_config_rom()
> 		-> Schedule Bus Reset
> 	...
> 	ioctl()
> 	ohci_set_config_rom()
> 	  stale ohci->next_config_rom is set and has not been processed yet, so return -EBUSY
> 	Bus reset fires
> 	
> Result -> Incorrect Config Rom is published (only the first descriptor is included)

The window for an EBUSY condition actually existed already in the former
implementation but was of course very small, unlike now.

Granted, when I added the deferring of bus resets I missed that (a)
card->driver->set_config_rom()'s return value is not passed up and acted
upon in firewire-core, (b) ohci_set_config_rom() fails if there is more
than one ROM change pending until the bus reset handler is executed, but
(c) we don't want to have to wait until the managed bus reset happens
before we issue the next descriptor addition or removal.

Considering a system in which two or more cards are present, it would be a
bit involved to enhance firewire-core to unroll Config ROM changes if
there was an error in set_config_rom calling loop.  From that point of
view, best would be a void-valued struct fw_card_driver.set_config_rom()
which always succeeds.

I.e. both EBUSY and ENOMEM conditions should best be eliminated.  Though
the EBUSY condition is the more serious one; the other is not as likely to
occur.

[...]
> Since I am not too familiar with this code, I would like to propose the following fix; if it looks good I will send a patch:
> 
> diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
> index e3c8b60..a027495 100644
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -1973,9 +1973,10 @@ static int ohci_set_config_rom(struct fw_card *card,
>  {
>         struct fw_ohci *ohci;
>         unsigned long flags;
> -       int ret = -EBUSY;
>         __be32 *next_config_rom;
>         dma_addr_t uninitialized_var(next_config_rom_bus);
> +       __be32 *old_next_config_rom = NULL;
> +       dma_addr_t uninitialized_var(old_next_config_rom_bus);
>  
>         ohci = fw_ohci(card);
>  
> @@ -2014,22 +2015,39 @@ static int ohci_set_config_rom(struct fw_card *card,
>  
>         spin_lock_irqsave(&ohci->lock, flags);
>  
> -       if (ohci->next_config_rom == NULL) {
> -               ohci->next_config_rom = next_config_rom;
> -               ohci->next_config_rom_bus = next_config_rom_bus;
> -
> -               copy_config_rom(ohci->next_config_rom, config_rom, length);
> +       /* If there is an already pending config_rom update, 
> +        * grab the memory and dma addresses so that we can free
> +        * them, and then replace the pending info with the 
> +        * new config_rom info
> +        */
> +        
> +       if (ohci->next_config_rom != NULL) {
> +               old_next_config_rom = ohci->next_config_rom;
> +               old_next_config_rom_bus = ohci->next_config_rom_bus;
> +       }
> +       
> +       ohci->next_config_rom = next_config_rom;
> +       ohci->next_config_rom_bus = next_config_rom_bus;
>  
> -               ohci->next_header = config_rom[0];
> -               ohci->next_config_rom[0] = 0;
> +       copy_config_rom(ohci->next_config_rom, config_rom, length);
>  
> -               reg_write(ohci, OHCI1394_ConfigROMmap,
> -                         ohci->next_config_rom_bus);
> -               ret = 0;
> -       }
> +       ohci->next_header = config_rom[0];
> +       ohci->next_config_rom[0] = 0;
>  
> +       reg_write(ohci, OHCI1394_ConfigROMmap,
> +                 ohci->next_config_rom_bus);
> +       
>         spin_unlock_irqrestore(&ohci->lock, flags);
>  
> +        
> +       /* If there was pending config_rom update info free
> +        * the dma info.
> +        */
> +        
> +       if (old_next_config_rom != NULL)  
> +               dma_free_coherent(ohci->card.device, CONFIG_ROM_SIZE,
> +                                 old_next_config_rom, old_next_config_rom_bus);

Alas this is not save at this point.

While you can keep any races between CPUs in check by card->lock, you
still have to watch out for races between CPU and OHCI device.

As soon as you wrote the memory buffer address into OHCI1394_ConfigROMmap,
you need to work with the assumption that the OHCI is reading in that
area from now on, since a bus reset could happen any time.

Which means that bus_reset_tasklet is the only point (besides pci_remove)
at which a buffer that was announced by reg_write(ohci,
OHCI1394_ConfigROMmap, ...) can be deallocated.

> +       
>         /*
>          * Now initiate a bus reset to have the changes take
>          * effect. We clean up the old config rom memory and DMA
> @@ -2037,13 +2055,10 @@ static int ohci_set_config_rom(struct fw_card *card,
>          * controller could need to access it before the bus reset
>          * takes effect.
>          */
> -       if (ret == 0)
> -               fw_schedule_bus_reset(&ohci->card, true, true);
> -       else
> -               dma_free_coherent(ohci->card.device, CONFIG_ROM_SIZE,
> -                                 next_config_rom, next_config_rom_bus);
>  
> -       return ret;
> +       fw_schedule_bus_reset(&ohci->card, true, true);
> +
> +       return 0;
>  }
> 

Instead of two buffers, we could work with a linked list of arbitrary many
buffers.

But that would still live the ENOMEM condition to be handled.

I wonder, can we come up with a scheme that works with a fixed number of
buffers that were preallocated in pci_probe?
-- 
Stefan Richter
-=====-==-== -=-- ====-
http://arcgraph.de/sr/



