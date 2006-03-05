Message-ID: <440ACEC6.3000003@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: cpu usage of dma_region_sync_for_cpu
References: <20060301225011.GX1055@surrealistic.net> <440AC78A.4090509@s5r6.in-berlin.de>
In-Reply-To: <440AC78A.4090509@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  5 16:35:05 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jim Westfall <jwestfall@surrealistic.net>

I wrote:
> Jim Westfall wrote:
...
>> -static inline int dma_region_find(struct dma_region *dma, unsigned 
>> long offset, unsigned long *rem)
>> +static inline int dma_region_find(struct dma_region *dma, unsigned 
>> long offset, unsigned int start, unsigned long *rem)
...
> [...and update all calls of dma_region_find...]
...
of which there are two times two calls with a pattern like Jim's patch 
optimizes (i.e. dma_region_sync_for_{cpu,device}) and one single call 
(i.e. dma_region_offset_to_bus). All these three users of 
dma_region_find are lean, macro-like, exported functions.

So what about the inlining of dma_region_find? Wouldn't it be better to 
make dma_region_find an extern exported function --- and make 
dma_region_sync_for_{cpu,device} and dma_region_offset_to_bus static 
inline functions implemented in dma.h?
-- 
Stefan Richter
-=====-=-==- --== --=-=
http://arcgraph.de/sr/



