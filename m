Message-ID: <3EE22B54.3070108@cs.unc.edu>
From: Justin Hensley <hensley@cs.unc.edu>
MIME-Version: 1.0
Subject: Re: DMA to a specific address.
References: <3EE1074B.10605@cs.unc.edu> <20030606195423.A26957@morpheus>
In-Reply-To: <20030606195423.A26957@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun  7 11:14:07 2003
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>


Dan Maas wrote:

>* Justin Hensley (hensley@cs.unc.edu) wrote:
>  
>
>>I have an nForce2 motherboard, and I want to DMA video straight from 
>>firewire to texture memory.  It seems like this should be possible with 
>>an nForce motherboard, since the the video card memory is shared with 
>>the main memory.  Nvidia has an API for allocating video memory.  I'd 
>>like to tell the video1394 subsystem to use the address that I get from 
>>the nvidia API. 
>>    
>>
>
>Basically what you need to do is find the PCI bus address of the
>target buffer. Once you have a valid PCI bus address, you can do any
>kind of DMA operation you want.
>
Will this be necessary for an nForce motherboard?  For nForce the video 
memory is actually main memory (AFIAK).  So when I allocate 'video 
memory' via nvidia's API, it is actually setting somewhere in main 
memory.  I've never done any kernel driver development, but it seems 
that the fact that the video and main memory are shared should allow me 
to do some cool things (like DMA straight to video memory) fairly easily. 

For now, I'll try and grab the kernel driver book and take look at the 
memory mapping stuff.  Ultimately, it be nice to be able to do the DMA 
trick with any nvidia card (AGP-based, or nForce)

thanks!
-j




