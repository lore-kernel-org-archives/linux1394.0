From: Ben Collins <bcollins@debian.org>
Subject: Re: trunk drivers freeze during/after init
Message-ID: <20040229141604.GB2416@phunnypharm.org>
References: <200402291411.i1TEBh79015761@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200402291411.i1TEBh79015761@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 29 06:32:00 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Feb 29, 2004 at 03:14:16PM +0100, Stefan Richter wrote:
> On 29 Feb, I wrote:
> > But I wonder about the constructor callback. The initialization
> > done in the ctor since rev 1166 was done in hpsb_alloc_packet()
> > in rev 1165 and before, that is on a per packet basis. But the
> > ctor callback is only used "when new pages are allocated by the
> > cache". As far as I understand slab.c, the callback is called in
> > cache_grow() only. Does that mean that packet->header/list/state/
> > generation/refcnt are not initialized per packet anymore? Don't
> > they need to be?
> 
> I fetched rev 1175 now and put the whole functionality from
> hpsb_packet_ctor() back into hpsb_alloc_packet(). Looks like it
> works again.

Can you try the patch I sent? I'd atleast like to put the memset into
the ctor.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



