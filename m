Date: Sat, 12 May 2012 21:37:13 +0930
From: Jonathan Woithe <jwoithe@just42.net>
Subject: Re: libraw1394 plans
Message-ID: <20120512120713.GD17008@marvin.atrad.com.au>
References: <20120511204434.0988645b@stein>
MIME-Version: 1.0
In-Reply-To: <20120511204434.0988645b@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: jwoithe@just42.net, linux1394-devel@lists.sourceforge.net

On Fri, May 11, 2012 at 08:44:34PM +0200, Stefan Richter wrote:
> 4. Add an API which does the same as raw1394_read_cycle_timer() but lets
> the user select a clock other than CLOCK_REALTIME (e.g. the monotonic
> clock which is never reset by ntpd or other means to set the clock).
> http://subversion.ffado.org/ticket/242
> 
>   - Should that new API stay with u_int64_t *local_time (microseconds,
>     i.e. a like the struct timeval *tv argument of gettimeofday() but
>     rolled out to tv_sec * 1000000 + tv_usec), or should we make use of
>     the nanoseconds resolution that the underlying ioctl would offer, e.g.
>     as struct timespec *tp like the respective argument of clock_gettime()?
>     Even if nanoseconds resolution is not required by the application, the
>     application might want to use clock_gettime() along with this new
>     libraw1394 API too.

Refer to my comment in FFADO ticket 242.  In short I'm not fussed, but there
could be advantages to going the timespec route.

>   - Does anybody have a suggestion for a name?  I would tastelessly call it
>     raw1394_read_cycle_timer2().  Or raw1394_read_cycle_timer_and_clock()
>     perhaps?

I'm no good with names. :-(  If we return the clock as well then the
latter suggestion makes its purpose clear.

Regards
  jonathan



