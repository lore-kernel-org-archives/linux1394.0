From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Is this an issue?
Message-ID: <20030313225100.A1232@morpheus>
References: <0F88EBFA1ECDAB429C6E2500803A109611CDBB@exchange.ttcdas.com> <20030313224436.A7592@morpheus> <1047621637.1041.13.camel@titanium>
Mime-Version: 1.0
In-Reply-To: <1047621637.1041.13.camel@titanium>; from kberg@pobox.com on Thu, Mar 13, 2003 at 10:00:37PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 13 22:42:13 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>
Cc: Alberto Perez <APerez@TTCDAS.com>, linux1394-devel@lists.sourceforge.net, John Roach <JRoach@TTCDAS.com>

* Steve Kinneberg (kberg@pobox.com) wrote:
> Umm. If you just simply switch the if() and else if() parts you'll still
> have the same effective logic.  If you're trying to ensure that
> recv->block_irq_interval will be at least one then I think that
> switching your if() and else if() clauses and remove the else would do
> the trick (or was this what you were already thinking):
> 
> 		recv->block_irq_interval = iso->irq_interval / recv->nblocks;
> 		if(recv->block_irq_interval*4 > recv->nblocks)
> 			recv->block_irq_interval = recv->nblocks/4;
> 		if(recv->block_irq_interval < 1)
> 			recv->block_irq_interval = 1;

Yes, that looks better. I have applied the fix (to both linux-2.4
branch and trunk).

In the future I think it might be better to change the definition of
irq_interval so that it directly corresponds to pages in buffer-fill
mode rather than awkwardly converting from packets. But, that may be
too OHCI-specific, as well as incompatible with existing code. I'll
leave things as they are for now.

Regards,
Dan



