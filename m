Message-ID: <3EE3FF7D.6070906@cs.unc.edu>
From: Justin Hensley <hensley@cs.unc.edu>
MIME-Version: 1.0
Subject: Re: DMA to a specific address.
References: <3EE1074B.10605@cs.unc.edu> <20030606195423.A26957@morpheus> <3EE239B5.4070600@cs.unc.edu> <20030607164339.A28750@morpheus>
In-Reply-To: <20030607164339.A28750@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun  8 20:32:02 2003
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

Cool, thanks for the pointers.

I've bought a copy of  "Linux Device Drivers", and after I've read 
through that, I'll give adding DMA'ing to user specified addresses a go.

thanks!
-j

Dan Maas wrote:

>* Justin Hensley (hensley@cs.unc.edu) wrote:
>  
>
>>Let's say I have the user-space address of a chunk memory.  Is it 
>>possible to figure out the kernel virtual address
>>    
>>
>
>That's fairly easy... Instead of the kernel virtual address (which
>might not exist), what you really want is the struct page* pointer for
>each page in the buffer. (the buffer is not going to be physically
>contiguous, so you need to perform these operations once for each page
>in the buffer). You take the user-space address and pass it through
>the pgd/pmd/pte_offset() macros to get the underlying struct page*.
>See the "Linux Device Drivers" book, or mm/memory.c, for examples of
>this technique.
>
>Note: you have to make sure that the pages are actually present in
>RAM, and marked reserved so that the memory manager won't re-map them
>during a DMA operation. You also have to make sure the NVIDIA driver
>doesn't re-map the pages itself. I can't think of a reason why these
>conditions wouldn't hold, but you'll have to ask NVIDIA to be
>sure. (in general you will have to make sure the FireWire subsystem
>does not try to access the pages after they've been moved or freed. If
>this is a one-off test project, I wouldn't worry too much. If it's for
>something mission-critical then I'd check more carefully when the
>mappings are set up and destroyed).
>
>  
>
>>and then tell the firewire subsystem to DMA the data to there?
>>    
>>
>
>Once you have the struct page* pointers, you can call pci_map_sg() to
>make the whole buffer visible to the FireWire card for
>DMA. pci_map_sg() takes your struct page* pointers and gives you back
>a set of bus addresses that are legal as sources or destinations for
>DMA.
>
>You'll probably have to modify the ieee1394 code slightly to DMA to
>arbitrary bus addresses. e.g. if you're using the rawiso path, you'll
>need to tweak the read/write functions so they accept an arbitrary bus
>address. This is not a big deal and something we should probably be
>doing anyway.
>
>I *think* this approach will work even if the struct page* pointers
>correspond to pages on a video card, rather than in system
>RAM. However this gets into deeper issues with how AGP/PCI pages are
>mapped, that I myself don't fully understand. So you are on your own
>beyond that point :)
>
>Regards,
>Dan
>  
>




