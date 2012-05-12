Date: Sat, 12 May 2012 21:34:10 +0930
From: Jonathan Woithe <jwoithe@just42.net>
Subject: Re: libraw1394 plans
Message-ID: <20120512120410.GC17008@marvin.atrad.com.au>
References: <20120511204434.0988645b@stein>
 <20120511205330.37ddfb79@stein>
MIME-Version: 1.0
In-Reply-To: <20120511205330.37ddfb79@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: jwoithe@just42.net, linux1394-devel@lists.sourceforge.net

Hi Stefan

On Fri, May 11, 2012 at 08:53:30PM +0200, Stefan Richter wrote:
> On May 11 Stefan Richter wrote:
> > 4. Add an API which does the same as raw1394_read_cycle_timer() but lets
> > the user select a clock other than CLOCK_REALTIME (e.g. the monotonic
> > clock which is never reset by ntpd or other means to set the clock).
> > http://subversion.ffado.org/ticket/242
> 
> More interesting to me would be to convert libffado away from libraw1394

For sure.  That has a number of advantages.

> but that would by far exceed the spare time that I would be ready to
> dedicate.

Indeed.  At this point, with developer resources limited as they are, we
would really need someone to step up and see this to completion relatively
rapidly if it's going to fly.  Like you, I simply don't have that sort of
time at present.

The other issue is that the ultimate long-term plan is to move the streaming
engine into the kernel.  Although the timeline on this is completely unknown
at present, it may not be worth dedicating the effort to move away from
libraw1394 now.  If the move was done after the streaming engine's
transition to kernel space, one would only have to deal with the async
control/mixer interface which will be much easier.

> And others might not be appreciative of the regression risks.

Agreed, at least if such risks were spread over many months.

Regards
  jonathan



