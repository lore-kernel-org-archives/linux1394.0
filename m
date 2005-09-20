Message-ID: <43308803.6010806@nomadics.com>
From: Virgil Smith <virgil@nomadics.com>
MIME-Version: 1.0
Subject: Re: A Curiosity: What invokes sbp2_handle_status_write?
References: <432F0EFA.7080303@nomadics.com> <20050920213237.GE1114@conscoop.ottawa.on.ca>
In-Reply-To: <20050920213237.GE1114@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 20 15:10:25 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394 <linux1394-devel@lists.sourceforge.net>

Yeah the effects of sbp2_handle_PHYSDMA_write are pretty obvious.

I'm still interested if anyone understands what invokes 
sbp2_handle_STATUS_write.  If nothing does then I'd be interested in why 
this ~150 line routine that sounds as if its vital to processing the 
results of any command sent to the hardware, but never runs, is just 
lying around.

Also, as turning off physical DMA on ohci is currently broken and I've 
been recommending a fix, I'm very curious to hear what the effects of 
actually turning off phys_dma in ohci will be with respect to 
sbp2_handle_status_write and its side effects.


Jody McIntyre wrote:
...
> It _won't_ run if physical DMA is enabled.  It's there for adapters that
> don't support physical DMA and for debugging (you can turn off physical
> DMA on ohci and define IEEE1394_SBP2_PACKET_DUMP and then you'll get
> dumps of every sbp2 packet.)
> 
> 
>>Also, if this routine never runs in the current code configuration, what 
>>would be the result if it DID run?
> 
> 
> The result is what you'd expect, at least on architectures where
> bus_to_virt is defined.




