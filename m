Date: Thu, 11 Aug 2011 08:51:59 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire-ohci: DMA-API: device driver tries to free an invalid
	DMA memory address
Message-ID: <20110811085159.42522d39@stein>
In-Reply-To: <20110810164515.78a8f06d@stein>
References: <20110810164515.78a8f06d@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Aug 10 Stefan Richter wrote:
> For the list to know:
> Mads Kiilerich wrote at
> https://bugzilla.redhat.com/show_bug.cgi?id=728185 :
[...]
> backtrace:
> :WARNING: at lib/dma-debug.c:800 check_unmap+0x9c/0x67f()
> :firewire_ohci 0000:05:00.0: DMA-API: device driver tries to free an invalid DMA memory address
[...]
> : [<f7a755ee>] dma_free_coherent+0x6a/0x8f [firewire_ohci]
> : [<f7a77c9e>] ohci_enable+0x3c2/0x439 [firewire_ohci]
> : [<f7a4d7c4>] fw_card_add+0x45/0x71 [firewire_core]
> : [<f7a78e8d>] pci_probe+0x377/0x4a1 [firewire_ohci]

There is a dmesg attached to the Fedora bug which shows a request_irq
failure right before the bug.

Evidently the dma_free_coeherent call arguments in

	if (request_irq(dev->irq, irq_handler,
			pci_dev_msi_enabled(dev) ? 0 : IRQF_SHARED,
			ohci_driver_name, ohci)) {
		fw_error("Failed to allocate interrupt %d.\n", dev->irq);
		pci_disable_msi(dev);
		dma_free_coherent(ohci->card.device, CONFIG_ROM_SIZE,
				  ohci->config_rom, ohci->config_rom_bus);
		return -EIO;
	}

are wrong.  Should be ohci->next_config_rom and ohci->next_config_rom_bus.

[...]
> :(Machine is working through ssh, graphic works with nomodeset and fbdev, USB is completely dead.)

The USB issue is totally unrelated to the DMA unmapping bug, as the
dmesg at the Fedora bug reveals.
-- 
Stefan Richter
-=====-==-== =--- -=-==
http://arcgraph.de/sr/



