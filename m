Date: Wed, 18 Nov 2009 11:48:50 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [PATCH firewire] Make cycleMatch ISO transmission work
Message-ID: <20091118164850.GA9412@redhat.com>
References: <20091117172917.GA7866@redhat.com>
	<4B030501.1050803@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <4B030501.1050803@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Nov 17, 2009 at 09:18:09PM +0100, Stefan Richter wrote:
> Jay Fenlason wrote:
> > @@ -1439,6 +1441,20 @@ static irqreturn_t irq_handler(int irq, 
> >  			  OHCI1394_LinkControl_cycleMaster);
> >  	}
> >  
> > +	if (unlikely(event & OHCI1394_cycleInconsistent)) {
> > +		/*
> > +		 * We need to clear this event bit in order to make
> > +		 * cycleMatch ISO transmission work.  In theory we should
> 
> Indeed.  Good catch.  BTW, iso reception with cycleMatch flag is
> affected as well --- according to the spec.
> 
> I'll queue this fix for 2.6.33(-rc1).  Actually it is easy enough to go
> in quicker, but apparently ffado is the only big user of the cycle match
> feature, and we also need to merge at least the iso xmit hardware
> timestamp extension to fw-ohci and fw-cdev to get ffado going.

I hadn't gotten around to testing cycle-match iso reception.  I
suppose I should.  And skip/sync processessing too. . .

For the iso xmit hardware timestamp, you only need to change fw-ohci.
fw-cdev just passes what it was told to userspace. :-)

> > +		 * stop all running ISO transmission streams now, and restart
> > +		 * them at least least two cycles later.  In practice we
> 
> One 'least' too many. :-)

Awake?  me?

> > +		 * don't have a way to tell userspace what happened, so
> > +		 * we quietly hope that a Bus Reset came along somewhere
> > +		 * around now. . .  FIXME, but it won't be easy.
> > +		 */
> > +		if (printk_ratelimit())
> > +			fw_notify("isochronous cycle inconsistent\n");
> > +	}
> 
> The kernel could do something by itself behind userspace's back.  But
> whether we need that is another question.  The spec says /should/ rather
> than /shall/.  And ffado is already monitoring cycles and acts on cycle
> discrepancies to some degree, AFAIU.
> 
> May I change the comment like this?
> 
> 		/*
> 		 * We need to clear this event bit in order to make
> 		 * cycleMatch isochronous I/O work.  In theory we should
> 		 * stop active cycleMatch iso contexts now and restart
> 		 * them at least two cycles later.  (FIXME?)
> 		 */

Sure, go ahead.


In other news, with a fix for the missing be32_to_cpu() in my
libraw1394 patch, I got ffado/jackd to start up and run for a while
last night.  I should have a revised patch later today.

			-- JF



