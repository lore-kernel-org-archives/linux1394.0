Date: Wed, 7 Sep 2011 14:31:55 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH RFC] Add support for TSB41BA3D phy
Message-ID: <20110907143155.19be0a9e@stein>
In-Reply-To: <201109070751.p877pM4T006634@post.webmailer.de>
References: <201109070751.p877pM4T006634@post.webmailer.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephan Gatzka <stephan@gatzka.org>
Cc: linux1394-devel@lists.sourceforge.net

On Sep 07 Stephan Gatzka wrote:
> > > +	reg = (reg >> 2) & 0x3;
> > > +	if ((reg & 0x1) != 0) {
> > > +		/* port is connected */
> > > +		status = 0x2;
> > > +		if ((reg & 0x2) != 0) {
> > > +		/* port is a child node */
> > > +			status = status | 0x1;
> > > +		}
> > > +	} else {
> > > +	  /* port is not connected */
> > > +	  status = 0x1;
> > > +	}
> > > +	return status;
> > 
> > Shorter:
> > 
> > 	if (reg & 4)
> > 		return reg & 8 ? 2 : 3;
> > 
> > 	return 1;
> > 
> > > +}
> 
> I'm not really a fan of the ? operator, but o.k.

I very much am, obviously.  Or how about this?

	if (reg & 4)
		return 3 - (reg >> 3 & 1);

	return 1;

On second thought:  Should the Connected bit be ignored if the Disabled
bit is set?  If so, then e.g.

	if ((reg & 5) == 4)
		return 3 - (reg >> 3 & 1);

	return 1;

or with more lines

	switch (reg & 0x0d) {
	case 0x04:
		return 3;	/* connected to child node */
	case 0x0c:
		return 2;	/* connected to parent node */
	}
	return 1;		/* not connected */

If connected and able to receive other nodes' self IDs, the receiveOK bit
is 1, so reg & 0x0f and case 0x06 and case 0x0e would actually be the same
here or perhaps even more correct.

> > > +	if (reg < 0)
> > > +		return self_id_count;
> > 
> > Hmm.  Not sure if this is the best way of failure exit.
> 
> The intention was to have only a minimum impact on the existing code. But of course I can implement more elaborate things.

Well, let's see how your next take looks like, when there are even more
phy_reg_read/write error checks in it, and the mutex taken and released.

> > > +	self_id = self_id | ((reg & 0x40) << 5); /* contender */
> > 
> > c is always 1.

PS, the ieee1394 stack had a module parameter to switch all IRM
functionality off.  But I do not expect that we ever add such an ability
to the firewire stack.
-- 
Stefan Richter
-=====-==-== =--= --===
http://arcgraph.de/sr/



