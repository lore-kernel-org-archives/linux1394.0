Message-ID: <3F49D2BA.2060009@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: libraw1394: allocating ARM buffer with vmalloc (Re: libraw1394
 release coming)
References: <3F492088.5050507@ict.tuwien.ac.at> <4889.1061791819@www18.gmx.net>
In-Reply-To: <4889.1061791819@www18.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug 25 08:34:04 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

a.neundorf-work@gmx.net wrote:
>>OK. I commited your patch for 2.5 on trunk. 
>>I did one modification: 
>>Now we always use vmalloc to allocate these buffers. I removed your  
>>check of the size (your patch used vmalloc for buffers > 128 kb and  
>>kmalloc for smaller ones). I think it does not make much sense to check  
>>against 128 kb. If we do such check, the size of a page as limit would  
>>make more sense (using kmalloc for buffers up to one page and and  
>>vmalloc for bigger ones), but IMHO it should be OK to generally use 
>>vmalloc. 
> 
>  
> I did the same in my first version of the patch, but then somebody
> complained 
> that using vmalloc() for blocks below 128kb would waste resources compared 
> to using kmalloc(), since there is some overhead (as he stated in his mail).

According to Rubini's book "Linux Device Drivers" vmalloc has more 
overhead, because it has to build page tables. It says, "Therefore, it 
doesn't make sense to call vmalloc to allocate just one page." Hence I 
think the only reasonalbe limit for such condition could be the size of 
one page. Nevertheless I would not regard the additional overhead as a 
problem here, because this allocation does not happen frequently, but 
only once for each mapping.

>>I did not apply the patch on the 2.4 branch. I think, it could safely be  
>>applied, but because we have the code freeze, I do not want to do this  
>>without discussion. If nobody opposes, I would commit it on that branch  
>>as well. 
> 
>  
> I use it since months with 2.4 and it works here without any problems :-) 

Since Ben also suggested to apply it to linux-2.4, I commited it a few 
minutes ago.

Manfred




