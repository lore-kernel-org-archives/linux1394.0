Date: Tue, 19 Jun 2012 21:53:29 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 3/4 libraw1394] Add raw1394_read_cycle_timer_and_clock()
	API
Message-ID: <20120619215329.3216ae0a@stein>
In-Reply-To: <20120619122455.GA29102@marvin.atrad.com.au>
References: <20120618022713.78d98e88@stein> <20120618023138.6024c0fe@stein>
	<20120619122455.GA29102@marvin.atrad.com.au>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@just42.net>
Cc: linux1394-devel@lists.sourceforge.net

On Jun 19 Jonathan Woithe wrote:
> On Mon, Jun 18, 2012 at 02:31:38AM +0200, Stefan Richter wrote:
> > This is an extension relative to raw1394_read_cycle_timer().
> > It lets the client choose a system clock other than CLOCK_REALTIME.
> > 
> > Use case: http://subversion.ffado.org/ticket/242
> 
> Great, thanks for this.  FYI, initial support for this new API has been
> added to FFADO r2167.  The use of weak linkage should permit a transparent
> upgrade path - from r2167 on, FFADO will make use of the new API whenever
> its detected at run time regardless of what version was present at compile
> time.
> 
> I've successfully tested r2167 against an old libraw1394.  I am yet to patch
> my libraw1394 with this patch set to verify operation against that.  I'm
> also not sure how I can verify that this resolves the NTP interference
> issues in FFADO ticket 242 since the clocks in all my PCs are pretty good -
> we may have to rely on Stefan's time-challenged PC for that. :-)

Thanks, I'll test at the next opportunity and report at the ffado tracker.
To my understanding the issue should be fully reproducible everywhere though,
simply by "date -s ..." or any clock adjusting system preferences UI.
-- 
Stefan Richter
-=====-===-- -==- =--==
http://arcgraph.de/sr/



