Subject: Re: WARNING: Committing config-rom to trunk
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20040202155222.GS651@phunnypharm.org>
References: <20040201130915.GL868@phunnypharm.org>
	 <1075666443.3835.81.camel@dell.kberg.us>
	 <20040202134100.GH651@phunnypharm.org>
	 <1075737145.3964.22.camel@dell.kberg.us>
	 <20040202155222.GS651@phunnypharm.org>
Message-Id: <1075740560.6592.315.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  2 08:50:10 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: , Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2004-02-02 at 07:52, Ben Collins wrote:
> On Mon, Feb 02, 2004 at 07:52:26AM -0800, Steve Kinneberg wrote:
> > On Mon, 2004-02-02 at 05:41, Ben Collins wrote:
> > > On Sun, Feb 01, 2004 at 12:14:03PM -0800, Steve Kinneberg wrote:
> > > > On Sun, 2004-02-01 at 05:09, Ben Collins wrote:
> > > > > Stephen, one thing I'd like to see about is a flag to csr1212_parse_csr
> > > > > (maybe something in the csr struct) to force it to do quad-at-a-time
> > > > > reads of the config rom bus info block instead of causing long delays by
> > > > > trying to do the full read. I've never seen it work (except on local
> > > > > host reads, which is fast anyway).
> > > > 
> > > > OK, I figure since the bus info block is so small, that just reading it
> > > > 1 quadlet at a time would be fine for all cases.  The rest of the
> > > > ConfigROM will be read according to the contents of the max_rom field. 
> > > > If, for some reason, you want to force all ConfigROM reads to all nodes
> > > > to always be quadlet reads, just remove nodemgr_get_max_rom() from
> > > > nodemgr.c and set nodemgr_csr_ops.get_max_rom to NULL.
> > > 
> > > Well the main thing is that in the nodemgr, since we start reading so
> > > soon, we need to have the triple-attempt in nodemgr_bus_read(). If you
> > > always do a whole-bus-info read, it will always eat up 1 second before
> > > it does the quad reads. If there's 60 nodes on the bus, that's a minute
> > > of wasted time.
> > 
> > Maybe a better solution to the delay problem would be to parallelize the
> > reading of nodes by using the packet complete callback.  That way all
> > nodes, get read in the first second regardless of whether some nodes
> > responding immediately or not.
> 
> Are you worried about a packet storm when the bus first initializes and
> nodemgr probes 60 devices? Not to mention having to put all this work on
> keventd, or fork a kernel thread for each device probe.

I guess I'm not so concerned about the packet storm on the bus, but now
that I think about it more, the processing load on the host CPU could
starve other operations for a brief period.

It looks like Kristian's incr-bus-scan work is really the best way to
reduce after bus reset packet storms.

-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





