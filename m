From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: A Curiosity: What invokes sbp2_handle_status_write?
Message-ID: <20050920213237.GE1114@conscoop.ottawa.on.ca>
References: <432F0EFA.7080303@nomadics.com>
Mime-Version: 1.0
In-Reply-To: <432F0EFA.7080303@nomadics.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 20 14:34:24 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Virgil Smith <virgil@nomadics.com>
Cc: linux1394 <linux1394-devel@lists.sourceforge.net>

On Mon, Sep 19, 2005 at 02:18:18PM -0500, Virgil Smith wrote:
> sbp2.c registers this as an address range write callback handler via 
> hpsb_register_addrspace, but the associated address 
> (SBP2_STATUS_FIFO_ADDRESS) falls within the "Physical" request range for 
> OHCI (as it is configured in ohci1394.c) which means that writes to this 
> region won't be reported by the ohci host controller through interrupts, 
> nor will entries be made in the async request "dma context programs".
> 
> So I don't see how this routine would ever run if phys_dma is set for 
> ohci1394.c (its not clear to me that it would consistently run if 
> phys_dma is NOT set, but I'm trying to work that out).

It _won't_ run if physical DMA is enabled.  It's there for adapters that
don't support physical DMA and for debugging (you can turn off physical
DMA on ohci and define IEEE1394_SBP2_PACKET_DUMP and then you'll get
dumps of every sbp2 packet.)

> Also, if this routine never runs in the current code configuration, what 
> would be the result if it DID run?

The result is what you'd expect, at least on architectures where
bus_to_virt is defined.

Cheers,
Jody

> 
> 
> 
> 
> -------------------------------------------------------
> SF.Net email is sponsored by:
> Tame your development challenges with Apache's Geronimo App Server. Download
> it for free - -and be entered to win a 42" plasma tv or your very own
> Sony(tm)PSP.  Click here to play: http://sourceforge.net/geronimo.php
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



