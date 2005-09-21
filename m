From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: A Curiosity: What invokes sbp2_handle_status_write?
Message-ID: <20050921193759.GQ1114@conscoop.ottawa.on.ca>
References: <432F0EFA.7080303@nomadics.com> <20050920213237.GE1114@conscoop.ottawa.on.ca> <43308803.6010806@nomadics.com>
Mime-Version: 1.0
In-Reply-To: <43308803.6010806@nomadics.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 21 12:40:06 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Virgil Smith <virgil@nomadics.com>
Cc: linux1394 <linux1394-devel@lists.sourceforge.net>

On Tue, Sep 20, 2005 at 05:06:59PM -0500, Virgil Smith wrote:

> I'm still interested if anyone understands what invokes 
> sbp2_handle_STATUS_write.  If nothing does then I'd be interested in why 
> this ~150 line routine that sounds as if its vital to processing the 
> results of any command sent to the hardware, but never runs, is just 
> lying around.

That routine has nothing to do with physical DMA.  I've seen it get
called with physical DMA on, for example as a response to a login
request.  I'm not sure what conditions cause it to be called - see the
sbp2 spec.

Cheers,
Jody


> Also, as turning off physical DMA on ohci is currently broken and I've 
> been recommending a fix, I'm very curious to hear what the effects of 
> actually turning off phys_dma in ohci will be with respect to 
> sbp2_handle_status_write and its side effects.




