From: a.neundorf-work@gmx.net
MIME-Version: 1.0
References: <20030526102457.A18674@morpheus>
Subject: Re: [PATCH] Re: arm_register() problem with big memory areas
Message-ID: <21077.1054026278@www35.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May 27 02:05:08 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

You wrote: 
 
> * a.neundorf-work@gmx.net (a.neundorf-work@gmx.net) wrote: 
> > Changing the kfree()s to vfree()s fixed the crasg and seems to make it 
> > work for me ( I thought I wouldn't call  
> > any functions which would free the memory again so I thought I wouldn't 
> > have to care for this for testing  
> > purposes, but obviously I was wrong).  
>  
> I'm not sure this will work in general. vmalloc() memory is different 
> >from kmalloc() memory: it is not physically contiguous. Therefore if 
> you try to e.g. DMA a block of memory that crosses a page boundary, 
> you will get the wrong results. Also, you cannot directly map from 
> vmalloc() pages to I/O bus pages. 
>  
> I don't know the specifics about how this driver uses the memory, but 
> I would be very cautious about replacing kmalloc with vmalloc without 
> fully auditing the driver (to remove any assumption that the memory is 
> physically contiguous). I would also suggest that you switch between 
> kmalloc and vmalloc depending on the size of the allocation, since 
> vmalloc() must allocate at least one whole page (4096 bytes). 
>  
> The driver should be OK as long as it does not perform any DMA on the 
> vmalloc memory. 
 
Well, I'm completely new to kernel-level programming. 
I searched the whole drivers/ieee1394/ directory.  
addr->addr_space_buffer (the buffer which is now allocated using vmalloc())
is 
only used in calls to memcpy(), memset() and copy_from_user(). 
I guess this means there is no DMA work related to this buffer.  
 
Bye 
Alex 
 

-- 
+++ GMX - Mail, Messaging & more  http://www.gmx.net +++
Bitte lächeln! Fotogalerie online mit GMX ohne eigene Homepage!




