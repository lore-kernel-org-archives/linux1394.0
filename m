Message-ID: <45D5D050.3000901@jenoptik.com>
Date: Fri, 16 Feb 2007 16:40:00 +0100
From: Christian Steineck <christian.steineck@jenoptik.com>
MIME-Version: 1.0
Subject: Re: ohci1394: Howto getting isochronous receive to work with 1394b
	(fw800)?
References: <45D46B1D.6020003@jenoptik.com>
	<45D485B8.7000704@s5r6.in-berlin.de>
In-Reply-To: <45D485B8.7000704@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi again,


> Would you enter this as a bug at bugzilla.kernel.org? Thanks.
>   
done that.
> BTW, the bug not even limited to 1394b. 1394a already allows a payload
> of 4 kB, which together with iso packet headers exceeds ohci1394's
> buffer size limitation if PAGE_SIZE is 4 kB.
>
> The reason is AFAIU "merely" due to simplified buffer handling in
> ohci1394. Maybe video1394, dv1394, and/or raw1394 rely on this
> assumption too but I haven't checked.
>   
raw1394 relies on this definitly

> Possible temporary workaround: Split a stream on one channel into two
> streams, of course on different channels. Split payloads on the sender
> side, reassemble them on the receiver side. < /me ducks and runs.>
>   
mhhh - think of it as i had no chance to change anything on sender or 
receiver side ;op
> What has to be done: I don't know exactly. Rework ohci1394's iso buffer
> management and maybe setup of IR/IT DMA programs; check if the upper
> layer drivers are affected.
>   
I tried to figure out where to find the dma buffers the single packets 
are written to from the device. Therefore i first reduced the 
max_packet_size to < PAGE_SIZE in kernel per hand. This stopped the 
kernel from freezing when i was testing but leads to thousends of "IR 
DMA error - packet too long for buffer" in dmesg. This is due to the 
fact that in ohci_iso_recv_packetperbuf_task the event "0x02" is 
received. I think this is caused by more data coming from the wire than 
max_packet_size allows (please correct me if i'm wrong here). So i tried 
to figure out which dma buffer is to small by increasing various 
dma_buffers (in iso.c in hpsb_iso_common_init i altered the 
dma_region_alloc call) ... but i haven't found the right buffer yet - 
the "packet too long for buffer" message keeps. It is very difficult to 
understand how the dma is used and it is ment to be used. Maybe someone 
could give me some hints where to look exactly.

It would also be helpful to get some links or anything regarding dma programming in kernelspace (i've already found something here and there but nothing which describes these "dma programs").


bye and have a nice weekend

Christian





