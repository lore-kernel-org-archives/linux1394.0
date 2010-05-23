From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <201005232350.o4NNoTUE024908@turbo.physics.adelaide.edu.au>
Subject: Re: Removal schedule of the ieee1394 kernel drivers
Date: Mon, 24 May 2010 09:20:29 +0930 (CST)
In-Reply-To: <4BF9434D.5050901@s5r6.in-berlin.de> from "Stefan Richter" at May
	23, 2010 05:01:33 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Stefan Richter wrote: 
> Jonathan Woithe wrote:
> > So, is it possible to definitely answer the following question:
> > 
> >   I'm currently running kernel 2.6.33.1 with libraw1394 2.0.4, and ffado
> >   runs great under the old stack.  If I upgrade libraw1394 to 2.0.5 should I
> >   expect FFADO to run just as well under the new stack as it does under the
> >   old?
> > 
> > I really don't care if I have to upgrade my kernel to 2.6.34 to get this to
> > work either.  All I'm asking is whether there is a reasonable expectation
> > that at this point in time all the "little issues" which have been raised
> > about ffado and the new stack over the past 12 months have been dealt with
> > to be best of our knowledge, so the above steps should in all probability
> > "just work".
> 
> "Yes, but."  :-)

And therein lies the problem.

> In my own somewhat limited testing, mainly under 2.6.32 and now 2.6.34,
> juju works
> 
>   - not 100% as well as linux1394 as I seem to be able to use larger
>     buffer sizes under the latter (e.g. 3x 1024) than the former (which
>     I currently use at 3x 256 basically for desktop audio-out purpose;
>     unintuitively, larger settings considerably raise the probability of
>     jackd to die),

That is *really* odd - as you said, it's paradoxical that small buffers work
better.  Is the crash in FFADO, or in jackd itself?  Is this on the PC with
the funky RTC?

Regards
  jonathan



