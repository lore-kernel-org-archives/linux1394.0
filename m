Subject: Re: WARNING: Committing config-rom to trunk
From: Steve Kinneberg <kberg@[66.93.44.164]>
In-Reply-To: <20040201130915.GL868@phunnypharm.org>
References: <20040201130915.GL868@phunnypharm.org>
Message-Id: <1075666443.3835.81.camel@dell.kberg.us>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  1 20:28:14 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, 2004-02-01 at 05:09, Ben Collins wrote:
> I say "WARNING" because it is currently broken. Not in the sense that it
> will break crash, but in the sense that something is not scanning
> unit-dir's, so things like SBP-2 wont work.
> 
> I really want to get this stuff merged, and I fear that putting it in a
> branch will only serve to prolong that happening. I'm hoping that by
> putting it into trunk, people will step up and fix things.
> 
> There's lots of cleanups involved compared to the config-rom branch,
> mainly in the nodemgr and highlevel.
> 
> Stephen, one thing I'd like to see about is a flag to csr1212_parse_csr
> (maybe something in the csr struct) to force it to do quad-at-a-time
> reads of the config rom bus info block instead of causing long delays by
> trying to do the full read. I've never seen it work (except on local
> host reads, which is fast anyway).

OK, I figure since the bus info block is so small, that just reading it
1 quadlet at a time would be fine for all cases.  The rest of the
ConfigROM will be read according to the contents of the max_rom field. 
If, for some reason, you want to force all ConfigROM reads to all nodes
to always be quadlet reads, just remove nodemgr_get_max_rom() from
nodemgr.c and set nodemgr_csr_ops.get_max_rom to NULL.

> 
> So get to testing and hacking :)

Aye, aye, captain!





