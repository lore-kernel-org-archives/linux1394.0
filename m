Message-ID: <BAY104-F419B32355CE785B68525C8CF5C0@phx.gbl>
From: "Carlos Moffat" <raghos@hotmail.com>
Subject: Re: TSB43AB22/A Toshiba patch
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar  4 13:48:59 2005
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I have a toshiba satellite 5005-S504 with the same firewire chip. I've tried 
the patch below and it works (I applied it manually) with my computer 
(Slackware 10.0, kernel 2.4.26). The only gadget I have to test it is a 
external firewire HD, and I can mount it and tranfer stuff, although I get 
several errors like this:

Mar  3 04:42:24 localhost kernel: ieee1394: sbp2: aborting sbp2 command
Mar  3 04:42:24 localhost kernel: 0x28 00 02 a7 29 ec 00 00 08 00

when this happens the transfer rate (and in general the response of HD) is 
really slow, as it might be expected, I guess. I was unable to umount the HD 
as well.

In any case, I'm happy this is kind of working, and thanks to everybody who 
figured this out. Let me know if I can help test anything or give any ID 
info to add to the code.

Cheers,
Carlos

*** ohci1394.c.orig	2004-12-31 19:38:46.000000000 -0500
--- ohci1394.c	2005-01-06 02:03:42.000000000 -0500
***************
*** 3189,3199 ****
--- 3189,3210 ----
   	struct ti_ohci *ohci;	/* shortcut to currently handled device */
   	unsigned long ohci_base;

+ 	u16 data;
+
   	if (version_printed++ == 0)
   		PRINT_G(KERN_INFO, "%s", version);

+ 	pci_read_config_word(dev,PCI_CACHE_LINE_SIZE,&data);
+
           if (pci_enable_device(dev))
   		FAIL(-ENXIO, "Failed to enable OHCI hardware");
+
+ 	mdelay(10);
+ 	pci_write_config_word(dev,PCI_CACHE_LINE_SIZE,data);
+ 	pci_write_config_word(dev,PCI_INTERRUPT_LINE,dev->irq);
+ 	pci_write_config_dword(dev,PCI_BASE_ADDRESS_0,pci_resource_start(dev, 
0));
+ 	pci_write_config_dword(dev,PCI_BASE_ADDRESS_1,pci_resource_start(dev, 
1));
+
           pci_set_master(dev);

   	host = hpsb_alloc_host(&ohci1394_driver, sizeof(struct ti_ohci), 
&dev->dev);





