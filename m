Subject: Re: FW: Re: dv1394 code question
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <BAY101-F203A6DEC2EE83AC6FE4142FDAF0@phx.gbl>
References: <BAY101-F203A6DEC2EE83AC6FE4142FDAF0@phx.gbl>
Message-Id: <1103328125.3967.23.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 17 16:11:02 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ming lei <lei_ming@hotmail.com>
Cc: Dan Maas <dmaas@maasdigital.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

You are correct, and that is what my final remark was about. The first
implementation was against a version of ohci13984 that did not use
tasklets, rather direct inline irq handlers, and did not have problems
expect perhaps interrupt latency :-). After the tasklet was introduced,
I struggled to get it working perfectly. And now, I don't care because I
am using libiec61883 against raw1394 now. Of course, we still accept
patches, but I expect dv1394 to be retired someday, maybe around the
same time that devfs is retired from the kernel.

On Fri, 2004-12-17 at 23:45 +0000, ming lei wrote:
> Hi Dan,
> 
> Thanks for taking time to answer my questions in details. Right now I can 
> see the importance of the code. However, the receive buffer on the OHCI card 
> can still get overrun if ir_tasklet_func doesnt acknowledge the DMA chain 
> quick enough. The situation is like this: the buffer on the OHCI card is 
> limited, but say if system is busy and ir_tasklet_func doesnt get chance to 
> run in one time, so some packets in OHCI card buffer got DMA out to main 
> memory until the broken DMA link, then all the packets received later are 
> not able to be transfered to main memory so the new packets overwrite these 
> packets in the OHCI card buffer until ir_tasklet_func got run again but 
> already some packets got lost. In this situation, user may not get error 
> indication from the dv1394 driver, only the broken video.
> 
> Thanks
> Ming
> 





