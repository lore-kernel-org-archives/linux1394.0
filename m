Message-ID: <3F492088.5050507@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: libraw1394: allocating ARM buffer with vmalloc (Re: libraw1394 release
 coming)
References: <10350.1058336794@www68.gmx.net>
In-Reply-To: <10350.1058336794@www68.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Aug 24 13:34:03 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

a.neundorf-work@gmx.net wrote:
>>>Additionally I'd like to have the attached patch comitted, which uses  
>>>vamlloc() instead of kmalloc() for    
>>>allocationg memory blocks > 128K for arm memory areas, it stores which  
> 
>   
> Ok, here come two patches, this time created with diff -up and including a
> patch against 2.5.  
> Please apply.  

OK. I commited your patch for 2.5 on trunk.
I did one modification:
Now we always use vmalloc to allocate these buffers. I removed your 
check of the size (your patch used vmalloc for buffers > 128 kb and 
kmalloc for smaller ones). I think it does not make much sense to check 
against 128 kb. If we do such check, the size of a page as limit would 
make more sense (using kmalloc for buffers up to one page and and 
vmalloc for bigger ones), but IMHO it should be OK to generally use vmalloc.

I did not apply the patch on the 2.4 branch. I think, it could safely be 
applied, but because we have the code freeze, I do not want to do this 
without discussion. If nobody opposes, I would commit it on that branch 
as well.

Manfred




