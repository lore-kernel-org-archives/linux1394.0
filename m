In-Reply-To: <427BD45D.4050202@dennedy.org>
References: <c840e15f86e5ddd6f076fcc9611d7c09@key.net> <427BACAE.8010606@dennedy.org> <608B5747-EF76-4E00-A116-BA52CD59437A@mac.com> <427BD45D.4050202@dennedy.org>
Mime-Version: 1.0 (Apple Message framework v728)
Message-Id: <E7FA88AB-7010-41C6-B8B5-D70C1241BF6D@mac.com>
From: Niels <noggin@mac.com>
Subject: Re: Cycle seconds
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  6 13:54:54 2005
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Travis Griggs <tgriggs@key.net>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On May 6, 2005, at 1:32 PM, Dan Dennedy wrote:

> Niels wrote:
>
>> On May 6, 2005, at 10:43 AM, Dan Dennedy wrote:
>>
>>> Travis Griggs wrote:
>>> > One of the nice things about the isochronous firewire bus is  
>>> the  built
>>> > in time stamping via the cycle count. I use it quite a bit to   
>>> coordinate
>>> > data recv'ed with data xmit'ed. Which works well as long as  
>>> any  of the
>>> > differences in timing are less than a second. But if there  
>>> more  than a
>>> > second, then it gets kinda hard. IIRC, there's a 3 bit cycle  
>>> seconds
>>> > somewhere in the packet. Is there anyway to get access to this  
>>> in an
>>> > isoch callback. I think I asked about this a long time ago, I've
>>> > searched the archives as well as google, but am not turning   
>>> anything up.
>>>
>>> An iso packet contains a 16bit timestamp trailer. It contains  
>>> the  13 bits of the cycle counter (8KHz) and therefore only has 3  
>>> bits  for representing seconds. This is already supplied in the  
>>> callback.  In ohci1394.c, ohci_iso_recv_bufferfill_parse():
>>>
>>>     /* parse timestamp */
>>>     cycle = p[recv->dma_offset+0] | (p[recv->dma_offset+1]<<8);
>>>     cycle &= 0x1FFF;
>>>
>>> In ohci_iso_xmit_task():
>>>     /* parse cycle */
>>>     cycle = le32_to_cpu(cmd->output_last.status) & 0x1FFF;
>>>
>>>
>> This won't give you a wider seconds field, since the hardware  
>> only  stores 16 bits of timestamp in the trailer.. The masked out  
>> bits in  the trailer at the hardware DMA status field.
>>
>
> Of course it won't give you more seconds, but currently *no*  
> seconds are provided thru the callback, and he is just asking for  
> at least some of the seconds. There are 13 bits (mask 0x1FFF) for  
> cycle count and the 3 bits for the seconds are currently discarded.  
> I do not think it is safe to assume you can just use the seconds  
> field of the current value  of the cycle timer register combined  
> with the the cycle count field of the timestamp. The cycle timer  
> could reflect n+1 (mod 128) seconds when the timestamp is actually n.
>
Ah.. I didn't check the mask carefully..

I guess I didn't say it explicitly, but  yes, you'd have to do a  
little arithmetic for the wrap around case, just as you say.. I guess  
I didn't read the question carefully..  I thought he wanted a wider  
seconds wraparound time than 3 bits provide.

Never mind...

.n

Niels Gabel -- FireWire CPU Software
Apple Computer, Inc.




