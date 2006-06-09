Date: Thu, 8 Jun 2006 20:45:57 -0400
From: Bill Fink <billfink@mindspring.com>
Subject: Re: performance optimisations (take 2)
Message-Id: <20060608204557.23f9a7ac.billfink@mindspring.com>
In-Reply-To: <20060608173236.A10353@server.foo>
References: <4467ACEB.1030603@joow.be> <447DDFE8.4090104@s5r6.in-berlin.de>
	<447E9BED.3070006@joow.be> <4488941A.6000206@s5r6.in-berlin.de>
	<20060608173236.A10353@server.foo>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net, pieterp@joow.be

Another possible reason for the dummy read, although I don't know if
it applies here or not, is to insure the proper ordering of MMIO reads
and writes.  Here's an explanation from Documentation/io_ordering.txt:

"On some platforms, so-called memory-mapped I/O is weakly ordered.  On such
platforms, driver writers are responsible for ensuring that I/O writes to
memory-mapped addresses on their device arrive in the order intended.  This is
typically done by reading a 'safe' device or bridge register, causing the I/O
chipset to flush pending writes to the device before any reads are posted.  A
driver would usually use this technique immediately prior to the exit of a
critical section of code protected by spinlocks.  This would ensure that
subsequent writes to I/O space arrived only after all prior writes (much like a
memory barrier op, mb(), only with respect to I/O)."

I am not a kernel coding expert myself, and am just passing on some
info I've picked up in my readings of kernel related e-mail lists,
which may or may not apply in this particular case.

						-Bill



On Thu, 8 Jun 2006, Dan Maas wrote:

> It was my understanding that a PCI read is required in order to force
> pending PCI writes to be posted immediately to the bus. Otherwise they
> may be delayed until the next read, which would unnecessarily delay
> the start of ISO transmission.
> 
> Regards,
> Dan
> 
> * Stefan Richter (stefanr@s5r6.in-berlin.de) wrote:
> > Pieter Palmers wrote on 2006-06-01:
> > > The thing I'm mostly interested in is the "dummy read of the cycle 
> > > timer" in hbsp_iso_xmit_queue:
> > > 
> > >        /* wake DMA in case it is sleeping */
> > >        reg_write(xmit->ohci, xmit->ContextControlSet, 1 << 12);
> > > 
> > >        /* issue a dummy read of the cycle timer to force all PCI
> > >           writes to be posted immediately */
> > >        mb();
> > > 
> > >        reg_read(xmit->ohci, OHCI1394_IsochronousCycleTimer);
> > > 
> > > It's definatly a performance killer. But why is it there?
> > ...
> > 
> > Although I didn't get to the answer yet, I found the svn check-in which 
> > added these lines. Alas it was one big block of code, i.e. the diff 
> > doesn't tell you more than the comment already says.
> > 
> > r562 | dmaas | 2002-08-28 18:33:01 +0200 (Wed, 28 Aug 2002) | 1 line
> > 
> > ohci1394 implementation of new kernel ISO API
> > 
> >   branches/rawiso/ohci1394.c |  674 +++++++++++++++++++++++++++++++++++++
> >   1 files changed, 674 insertions(+)
> > 
> > But maybe Dan remembers the reason behind this method.



