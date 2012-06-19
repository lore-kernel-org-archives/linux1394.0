Date: Tue, 19 Jun 2012 21:54:55 +0930
From: Jonathan Woithe <jwoithe@just42.net>
Subject: Re: [PATCH 3/4 libraw1394] Add raw1394_read_cycle_timer_and_clock()
	API
Message-ID: <20120619122455.GA29102@marvin.atrad.com.au>
References: <20120618022713.78d98e88@stein>
 <20120618023138.6024c0fe@stein>
MIME-Version: 1.0
In-Reply-To: <20120618023138.6024c0fe@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: jwoithe@just42.net, linux1394-devel@lists.sourceforge.net

Hi Stefan

On Mon, Jun 18, 2012 at 02:31:38AM +0200, Stefan Richter wrote:
> This is an extension relative to raw1394_read_cycle_timer().
> It lets the client choose a system clock other than CLOCK_REALTIME.
> 
> Use case: http://subversion.ffado.org/ticket/242

Great, thanks for this.  FYI, initial support for this new API has been
added to FFADO r2167.  The use of weak linkage should permit a transparent
upgrade path - from r2167 on, FFADO will make use of the new API whenever
its detected at run time regardless of what version was present at compile
time.

I've successfully tested r2167 against an old libraw1394.  I am yet to patch
my libraw1394 with this patch set to verify operation against that.  I'm
also not sure how I can verify that this resolves the NTP interference
issues in FFADO ticket 242 since the clocks in all my PCs are pretty good -
we may have to rely on Stefan's time-challenged PC for that. :-)

Regards
  jonathan



