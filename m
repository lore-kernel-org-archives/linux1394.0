From: Ben Collins <bcollins@debian.org>
Subject: Re: WARNING: Committing config-rom to trunk
Message-ID: <20040202155222.GS651@phunnypharm.org>
References: <20040201130915.GL868@phunnypharm.org> <1075666443.3835.81.camel@dell.kberg.us> <20040202134100.GH651@phunnypharm.org> <1075737145.3964.22.camel@dell.kberg.us>
Mime-Version: 1.0
In-Reply-To: <1075737145.3964.22.camel@dell.kberg.us>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  2 08:02:10 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Feb 02, 2004 at 07:52:26AM -0800, Steve Kinneberg wrote:
> On Mon, 2004-02-02 at 05:41, Ben Collins wrote:
> > On Sun, Feb 01, 2004 at 12:14:03PM -0800, Steve Kinneberg wrote:
> > > On Sun, 2004-02-01 at 05:09, Ben Collins wrote:
> > > > Stephen, one thing I'd like to see about is a flag to csr1212_parse_csr
> > > > (maybe something in the csr struct) to force it to do quad-at-a-time
> > > > reads of the config rom bus info block instead of causing long delays by
> > > > trying to do the full read. I've never seen it work (except on local
> > > > host reads, which is fast anyway).
> > > 
> > > OK, I figure since the bus info block is so small, that just reading it
> > > 1 quadlet at a time would be fine for all cases.  The rest of the
> > > ConfigROM will be read according to the contents of the max_rom field. 
> > > If, for some reason, you want to force all ConfigROM reads to all nodes
> > > to always be quadlet reads, just remove nodemgr_get_max_rom() from
> > > nodemgr.c and set nodemgr_csr_ops.get_max_rom to NULL.
> > 
> > Well the main thing is that in the nodemgr, since we start reading so
> > soon, we need to have the triple-attempt in nodemgr_bus_read(). If you
> > always do a whole-bus-info read, it will always eat up 1 second before
> > it does the quad reads. If there's 60 nodes on the bus, that's a minute
> > of wasted time.
> 
> Maybe a better solution to the delay problem would be to parallelize the
> reading of nodes by using the packet complete callback.  That way all
> nodes, get read in the first second regardless of whether some nodes
> responding immediately or not.

Are you worried about a packet storm when the bus first initializes and
nodemgr probes 60 devices? Not to mention having to put all this work on
keventd, or fork a kernel thread for each device probe.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



