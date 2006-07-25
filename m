From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200607252341.k6PNfhIn016798@auster.physics.adelaide.edu.au>
Subject: Re: Raw1394 1394b 800Mbit/s Speed limitation?
Date: Wed, 26 Jul 2006 09:11:43 +0930 (CST)
In-Reply-To: <44C5F85B.3060609@s5r6.in-berlin.de> from "Stefan Richter" at Jul
	25, 2006 12:54:19 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

> Jonathan Woithe wrote:
> >>BTW, some people reported that IT has been broken since Linux 2.6.13.
> >>Linux 2.6.12 was the last kernel that worked for them. Nobody hunted
> >>this bug down yet.
> > 
> > FYI Iso transmit seems to work fine for me under 2.6.16 and 2.6.17, and I
> > *think* it's been ok even earlier than that.  I use it regularly as part of
> > driver development for a firewire audio interface I'm working on in
> > collaboration with the freebob guys.  However, one thing I did notice very
> > early on was that iso transmit was unreliable when using libraw1394 1.2.0.
> > Upgrading to version 1.2.1 fixed this for me.
> 
> Thanks, this is valuable information. As far as I can see from the 
> sources, 2.6.13...2.6.17 should work the same with respect to 
> isochronous transmission. Maybe the cause of the reports was related to 
> libraw1394 or there are driver problems with specific OHCI chips.

I seem to recall seeing something somewhere that the raw1394 kernel API was
tweaked at some point and that this required a minor change to libraw1394
(which was in libraw1394 1.2.1).  However, this all occurred right around
the time I started to get involved so I am not completely certain of the
details.  In any case, I notice the following libraw1394 log entries which
seem consistent with this view of events.

  ----
  r160 | ddennedy | 2005-07-04 13:34:22 +0930 (Mon, 04 Jul 2005) | 3 lines
  
  Fix raw1394_iso_xmit_write() to work with recent kernel change to raw1394
  to fix bug with stalling on buffer underrun.

  ----
  r159 | ddennedy | 2005-07-04 12:30:50 +0930 (Mon, 04 Jul 2005) | 1 line

  add sanity check to queuing of packets in rawiso xmit

Regards
  jonathan



