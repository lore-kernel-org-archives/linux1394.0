Message-ID: <489C9F88.1010901@s5r6.in-berlin.de>
Date: Fri, 08 Aug 2008 21:33:28 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: sbp2: stricter dma_sync
References: <tkrat.768de7e4b028b713@s5r6.in-berlin.de>	
	<1217877676.3318.32.camel@localhost.localdomain>	
	<48975F5F.90906@s5r6.in-berlin.de> <489845FC.4080104@panasas.com>	
	<48986B55.80403@s5r6.in-berlin.de> <489871B7.5050904@panasas.com>	
	<tkrat.4aaf6794a4dd49c1@s5r6.in-berlin.de>
	<1218222854.4801.6.camel@dmoore.corp.google.com>
In-Reply-To: <1218222854.4801.6.camel@dmoore.corp.google.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> On Fri, 2008-08-08 at 13:59 +0200, Stefan Richter wrote:
> 
>> Two dma_sync_single_for_cpu() were called in the wrong place.
>> Luckily they were merely for DMA_TO_DEVICE, hence nobody noticed.
>>
> 
> Speaking of dma_sync, I don't see _any_ dma_sync* function calls in the
> Juju codebase.  That can't be correct, can it?
> 
> At a minimum, it seems like the iso payload ought to have some since the
> buffers remain mapped throughout streaming.

Depends.

The syncs in ieee1394/sbp2.c are necessary because sbp2 keeps the ORB 
and page table DMA-mapped all the time from login till logout.  In order 
to rewrite their contents, the CPU has to _sync_for_cpu() them, write 
them, and _sync_for_device() them again before showing it to the target 
device.

You surely remember that we fought with firewire-ohci's descriptors; 
there were initially bugs in there where the CPU accessed them after 
DMA-mapping without syncing it.  We got rid of this issue by changing 
the allocations for descriptors to cache-coherent memory.

The remaining buffers which are dma_map_*()ed either need to be accessed 
  by the CPU only outside of the dma_map_*()/ dma_unmap_*() pairs, or we 
need to add dma_sync_*() pairs around any intervening CPU accesses.
-- 
Stefan Richter
-=====-==--- =--- -=---
http://arcgraph.de/sr/



