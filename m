In-Reply-To: <427BACAE.8010606@dennedy.org>
References: <c840e15f86e5ddd6f076fcc9611d7c09@key.net> <427BACAE.8010606@dennedy.org>
Mime-Version: 1.0 (Apple Message framework v728)
Message-Id: <608B5747-EF76-4E00-A116-BA52CD59437A@mac.com>
From: Niels <noggin@mac.com>
Subject: Re: Cycle seconds
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  6 11:48:47 2005
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Travis Griggs <tgriggs@key.net>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On May 6, 2005, at 10:43 AM, Dan Dennedy wrote:

> Travis Griggs wrote:
> > One of the nice things about the isochronous firewire bus is the  
> built
> > in time stamping via the cycle count. I use it quite a bit to  
> coordinate
> > data recv'ed with data xmit'ed. Which works well as long as any  
> of the
> > differences in timing are less than a second. But if there more  
> than a
> > second, then it gets kinda hard. IIRC, there's a 3 bit cycle seconds
> > somewhere in the packet. Is there anyway to get access to this in an
> > isoch callback. I think I asked about this a long time ago, I've
> > searched the archives as well as google, but am not turning  
> anything up.
>
> An iso packet contains a 16bit timestamp trailer. It contains the  
> 13 bits of the cycle counter (8KHz) and therefore only has 3 bits  
> for representing seconds. This is already supplied in the callback.  
> In ohci1394.c, ohci_iso_recv_bufferfill_parse():
>
>     /* parse timestamp */
>     cycle = p[recv->dma_offset+0] | (p[recv->dma_offset+1]<<8);
>     cycle &= 0x1FFF;
>
> In ohci_iso_xmit_task():
>     /* parse cycle */
>     cycle = le32_to_cpu(cmd->output_last.status) & 0x1FFF;
>
This won't give you a wider seconds field, since the hardware only  
stores 16 bits of timestamp in the trailer.. The masked out bits in  
the trailer at the hardware DMA status field.

As far as I know, the only place to access all 32 bits of the cycle  
time are in the OHCI cycle timer register... You may have to use the  
seconds field from the cycle timer to figure out what time it is in  
seconds and then used the dma stored timestamp for your cycle count.

> Try removing the maskings from those operations. The goal of the  
> design here was to do the iso header/trailer parsing and provide  
> discrete values to the user, but I suppose Dan Maas did not want to  
> add another item to the callbacks' parameter lists.
>
>
>
>
> -------------------------------------------------------
> This SF.Net email is sponsored by: NEC IT Guy Games.
> Get your fingers limbered up and give it your best shot. 4 great  
> events, 4
> opportunities to win big! Highest score wins.NEC IT Guy Games. Play to
> win an NEC 61 plasma display. Visit http://www.necitguy.com/?r=20
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>




