Subject: Re: Is this an issue?
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20030313224436.A7592@morpheus>
References: <0F88EBFA1ECDAB429C6E2500803A109611CDBB@exchange.ttcdas.com>
	 <20030313224436.A7592@morpheus>
Message-Id: <1047621637.1041.13.camel@titanium>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 13 22:01:09 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Alberto Perez <APerez@TTCDAS.com>, linux1394-devel@lists.sourceforge.net, John Roach <JRoach@TTCDAS.com>

On Thu, 2003-03-13 at 19:44, Dan Maas wrote:
> * Alberto Perez (APerez@TTCDAS.com) wrote:
> > Consider the following code fragment within the function ohci_iso_recv_init
> > 		/* iso->irq_interval is in packets - translate that to blocks */
> > 		/* (err, sort of... 1 is always the safest value) */
> > 1		recv->block_irq_interval = iso->irq_interval / recv->nblocks;
> > 2		if(recv->block_irq_interval < 1)
> > 3			recv->block_irq_interval = 1;
> > 4		else if(recv->block_irq_interval*4 > recv->nblocks)
> > 5			recv->block_irq_interval = recv->nblocks/4;
> > 
> > if recv->block_irq_interval == 1 after executing 1 and recv->nblock == 3 them
> > recv->block_irq_interval  == 0 after executing 5
> 
> Thanks, yes, this looks like a bug. block_irq_interval should *never*
> be less than 1.
> 
> I think I can fix it by reversing the if() and else if() parts, yes?

Umm. If you just simply switch the if() and else if() parts you'll still
have the same effective logic.  If you're trying to ensure that
recv->block_irq_interval will be at least one then I think that
switching your if() and else if() clauses and remove the else would do
the trick (or was this what you were already thinking):

		recv->block_irq_interval = iso->irq_interval / recv->nblocks;
		if(recv->block_irq_interval*4 > recv->nblocks)
			recv->block_irq_interval = recv->nblocks/4;
		if(recv->block_irq_interval < 1)
			recv->block_irq_interval = 1;

-- 
Steve Kinneberg <kberg@pobox.com>




