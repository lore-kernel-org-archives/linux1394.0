From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <201005231207.o4NC7hc2023453@mercury.physics.adelaide.edu.au>
Subject: Re: Removal schedule of the ieee1394 kernel drivers
Date: Sun, 23 May 2010 21:37:43 +0930 (CST)
In-Reply-To: <mailman.442284.1274556958.5237.linux1394-devel@lists.sourceforge.net>
	from "linux1394-devel-request@lists.sourceforge.net" at May 22,
	2010 07:35:58 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: peter@stuge.se, Jonathan Woithe <jwoithe@localhost>

> Jonathan Woithe wrote:
> >   Is ffado running with the new firewire stack?
> > 
> >   The answer is kind of yes. ... The other answer is still no.
> ..
> > For what it's work I'm still developing ffado under the old stack.
> 
> Are you surprised that ffado is not working as well as could be with
> the new stack? :) If you spend time on the legacy code path then the
> new code path will naturally stay behind more than neccessary.

My work on ffado is currently 100% in the driver code - not the lower level
infrastructure which deals with the libraw1394 interface.  I am not
intimately familiar with those lower layers and simply don't have time to
chase issues which crop up in those layers due to the use of the new stack. 
Sure, in an ideal world we'd all have been running the new stack for the
past 12 months and have it fully debugged by now, in addition to all the
other work we've also been doing on the drivers themselves.  However, this
is not an ideal world and I (and probably most of the rest of the FFADO
team) don't have an unlimited amount of time to send on FFADO (in fact for
the past 4 or so months I've had very little time at all for FFADO).  So
while the issues have remained with the new stack I have personally had very
little choice but to ignore the new stack and stick with what I know works
on my development machine.  Otherwise what little driver work I have got
done in the past 4-5 months simply wouldn't have happened.

Yes, this is not an ideal situation for precisely the reason you state, but
it is the reality at least for me.

Regards
  jonathan



