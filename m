From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200908030120.n731KRO4017628@mercury.physics.adelaide.edu.au>
Subject: Re: nosy with PCILynx (not v2)
Date: Mon, 3 Aug 2009 10:50:27 +0930 (CST)
In-Reply-To: <4A75B5C9.1000101@s5r6.in-berlin.de> from "Stefan Richter" at Aug
	02, 2009 05:50:33 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Hi Stefan

> >> I was running raw1394 + ieee1394 + ohci1394 but ffado was
> >> compiled against libraw 2.0. That's a reason for the SPLIT_TIMEOUT set
> >> failure. Now this is ok with libraw 1.3.
> > 
> > That's a little curious.  I was under the impression that libraw1394 2.x
> > behaved the same as version 1.x when running on top of the old kernel stack.
> > My understanding was that libraw1394 2.x simply added the capability to use
> > the new kernel stack if it were available.  In fact, I'm running libraw1394
> > 2.0.2 on my FFADO development system with the old firewire stack with no
> > obvious problems.  I haven't noticed any SPLIT_TIMEOUT errors but then again
> > I haven't been actively looking for them either.
> 
> Yes, this is supposed to work with libraw1394 2.x too without change in
> any applications or higher-level libraries, FFADO included. ... There was
> a number of bug fixes in the subsequent 2.0.x releases, but the notable
> ones were all in the new juju backend.  I.e. the raw1394 backend remained
> basically unchanged from 1.3 to 2.0/ 2.0.x.

Thanks for confirming this.  This has certainly been my experience.

> Except for the need to re-link due to the .so version bump.

Yes, certainly.

Regards
  jonathan



