Message-ID: <4197593B.4090204@mailcan.com>
From: Leon Woestenberg <leonw@mailcan.com>
MIME-Version: 1.0
Subject: Re: [uClinux-dev] RFC: PATCH to support IEEE1394 on non-PCI / non-MMU
 platforms
References: <41926EBF.6000006@mailcan.com> <20041114091248.GA30771@lst.de>
In-Reply-To: <20041114091248.GA30771@lst.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 14 05:10:14 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello Christoph,

thanks for your valuable feedback.

Christoph Hellwig wrote:

>>+#ifdef CONFIG_PCI
>> 	prog->kvirt = pci_alloc_consistent(dev, n_bytes, &prog->bus_addr);
>>+#else
>>+	prog->kvirt = kmalloc(n_bytes, in_interrupt()? GFP_ATOMIC: GFP_KERNEL);
>>+#endif
>> 	if (!prog->kvirt) {
>> 		printk(KERN_ERR "dma_prog_region_alloc: pci_alloc_consistent() failed\n");
>> 		dma_prog_region_free(prog);
>>@@ -45,7 +49,11 @@
>> void dma_prog_region_free(struct dma_prog_region *prog)
>> {
>> 	if (prog->kvirt) {
>>+#ifdef CONFIG_PCI
>> 		pci_free_consistent(prog->dev, prog->n_pages << PAGE_SHIFT, prog->kvirt, prog->bus_addr);
>>+#else
>>+		kfree(prog->kvirt);
>>+#endif
>>    
>>
>
>Please don't do things like this.  Use dma_alloc_coherent /
>dma_free_coherent (aka the generic routines) instead of the pci specific
>ones everywhere.  Also replace the struct pci_dev * with a struct device
>* and then you can derive that one either from the pci_dev or from your
>platform's busses implementation.
>  
>
Sorry I screwed up here. I have been trying to read up to the 2.6 
subsystems changes in PCI, DMA
and non-MMU support the last few days, and I quite expected this 
bring-forward of Steve's patch
was the wrong way.

But then, shouldn't ieee1394/dma.c be made totally independent of PCI 
(pci_*) altogether?

Regards,

Leon.



