From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Is this an issue?
Message-ID: <20030313224436.A7592@morpheus>
References: <0F88EBFA1ECDAB429C6E2500803A109611CDBB@exchange.ttcdas.com>
Mime-Version: 1.0
In-Reply-To: <0F88EBFA1ECDAB429C6E2500803A109611CDBB@exchange.ttcdas.com>; from APerez@TTCDAS.com on Thu, Mar 13, 2003 at 05:22:59PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 13 19:45:09 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alberto Perez <APerez@TTCDAS.com>
Cc: linux1394-devel@lists.sourceforge.net, John Roach <JRoach@TTCDAS.com>

* Alberto Perez (APerez@TTCDAS.com) wrote:
> Consider the following code fragment within the function ohci_iso_recv_init
> 		/* iso->irq_interval is in packets - translate that to blocks */
> 		/* (err, sort of... 1 is always the safest value) */
> 1		recv->block_irq_interval = iso->irq_interval / recv->nblocks;
> 2		if(recv->block_irq_interval < 1)
> 3			recv->block_irq_interval = 1;
> 4		else if(recv->block_irq_interval*4 > recv->nblocks)
> 5			recv->block_irq_interval = recv->nblocks/4;
> 
> if recv->block_irq_interval == 1 after executing 1 and recv->nblock == 3 them
> recv->block_irq_interval  == 0 after executing 5

Thanks, yes, this looks like a bug. block_irq_interval should *never*
be less than 1.

I think I can fix it by reversing the if() and else if() parts, yes?

The reason we haven't noticed this is because nblocks is usually
greater than 4. (in fact I'll have to check iso.c, we may have put in
something that limits nblocks, but I'll make the ohci fix just to be
safe).

Regards,
Dan



