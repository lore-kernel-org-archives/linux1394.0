From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200908021540.n72Feol7015306@mercury.physics.adelaide.edu.au>
Subject: Re: nosy with PCILynx (not v2)
Date: Mon, 3 Aug 2009 01:10:50 +0930 (CST)
In-Reply-To: <2105366842.3498731249225711771.JavaMail.root@zimbra1-e1.priv.proxad.net>
	from "Olivier Cloirec" at Aug 02, 2009 05:08:31 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olivier Cloirec <olivier.cloirec@free.fr>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Hi Olivier

> > > > Are you running the newer firewire-core and firewire-ohci drivers instead 
> > > > of raw1394 + ieee1394 + ohci1394? ... 
> > > 
> > > It is the old layer, with raw1394. I haven't try the new core yet. 
> > 
> > That sounds good - stick with this as stefan suggested. 
> I'm sorry, I was running raw1394 + ieee1394 + ohci1394 but ffado was
> compiled against libraw 2.0. That's a reason for the SPLIT_TIMEOUT set
> failure. Now this is ok with libraw 1.3.

That's a little curious.  I was under the impression that libraw1394 2.x
behaved the same as version 1.x when running on top of the old kernel stack.
My understanding was that libraw1394 2.x simply added the capability to use
the new kernel stack if it were available.  In fact, I'm running libraw1394
2.0.2 on my FFADO development system with the old firewire stack with no
obvious problems.  I haven't noticed any SPLIT_TIMEOUT errors but then again
I haven't been actively looking for them either.

Regards
  jonathan



