Date: Thu, 8 Jun 2006 17:32:36 -0400
From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: performance optimisations (take 2)
Message-ID: <20060608173236.A10353@server.foo>
References: <4467ACEB.1030603@joow.be> <447DDFE8.4090104@s5r6.in-berlin.de>
	<447E9BED.3070006@joow.be> <4488941A.6000206@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <4488941A.6000206@s5r6.in-berlin.de>;
	from stefanr@s5r6.in-berlin.de on Thu, Jun 08, 2006 at 11:18:18PM
	+0200
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Pieter Palmers <pieterp@joow.be>

It was my understanding that a PCI read is required in order to force
pending PCI writes to be posted immediately to the bus. Otherwise they
may be delayed until the next read, which would unnecessarily delay
the start of ISO transmission.

Regards,
Dan

* Stefan Richter (stefanr@s5r6.in-berlin.de) wrote:
> Pieter Palmers wrote on 2006-06-01:
> > The thing I'm mostly interested in is the "dummy read of the cycle 
> > timer" in hbsp_iso_xmit_queue:
> > 
> >        /* wake DMA in case it is sleeping */
> >        reg_write(xmit->ohci, xmit->ContextControlSet, 1 << 12);
> > 
> >        /* issue a dummy read of the cycle timer to force all PCI
> >           writes to be posted immediately */
> >        mb();
> > 
> >        reg_read(xmit->ohci, OHCI1394_IsochronousCycleTimer);
> > 
> > It's definatly a performance killer. But why is it there?
> ...
> 
> Although I didn't get to the answer yet, I found the svn check-in which 
> added these lines. Alas it was one big block of code, i.e. the diff 
> doesn't tell you more than the comment already says.
> 
> r562 | dmaas | 2002-08-28 18:33:01 +0200 (Wed, 28 Aug 2002) | 1 line
> 
> ohci1394 implementation of new kernel ISO API
> 
>   branches/rawiso/ohci1394.c |  674 +++++++++++++++++++++++++++++++++++++
>   1 files changed, 674 insertions(+)
> 
> But maybe Dan remembers the reason behind this method.
> -- 
> Stefan Richter
> -=====-=-==- -==- -=---
> http://arcgraph.de/sr/
> 
> 



