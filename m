From: Ben Collins <bcollins@debian.org>
Subject: Re: Kernel debug output caused by 1394 modules while using Kino + Kernel 2.6.5 (sleeping function called...)
Message-ID: <20040420030140.GF3647@phunnypharm.org>
References: <407A2EAF.1080508@cisco.com> <407B0A6D.3050304@cisco.com> <20040412212227.GY1947@phunnypharm.org> <1082429509.1673.72.camel@gaston>
Mime-Version: 1.0
In-Reply-To: <1082429509.1673.72.camel@gaston>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 19 20:31:07 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Benjamin Herrenschmidt <benh@kernel.crashing.org>
Cc: Richard Kinder <rkinder@cisco.com>, linux1394-devel@lists.sourceforge.net

On Tue, Apr 20, 2004 at 12:51:50PM +1000, Benjamin Herrenschmidt wrote:
> On Tue, 2004-04-13 at 07:22, Ben Collins wrote:
> > > Debug: sleeping function called from invalid context at 
> > > include/asm/semaphore.h:119
> > > in_atomic():1, irqs_disabled():1
> > > Call Trace:
> > > [<c01234ab>] __might_sleep+0xab/0xd0
> > > [<c0277b22>] dma_pool_destroy+0x22/0x160
> > > [<e08c9ea6>] free_dma_rcv_ctx+0x96/0x120 [ohci1394]
> > > [<e08c69d3>] ohci_devctl+0x7c3/0x9a0 [ohci1394]
> > > [<e0b23e9b>] hpsb_unlisten_channel+0x3b/0x60 [ieee1394]
> > > [<e4ea39c1>] handle_iso_listen+0x251/0x2d0 [raw1394]
> > > [<e4ea2021>] __alloc_pending_request+0x21/0x50 [raw1394]
> > > [<c0158fc6>] kmem_cache_alloc+0x136/0x1d0
> > > [<e4ea87f3>] state_connected+0x123/0x2c0 [raw1394]
> > > [<e4ea2021>] __alloc_pending_request+0x21/0x50 [raw1394]
> > > [<e4ea8a88>] raw1394_write+0xf8/0x150 [raw1394]
> > > [<c017c0b0>] vfs_write+0xe0/0x150
> > > [<c017c1d2>] sys_write+0x42/0x70
> > > [<c0109c49>] sysenter_past_esp+0x52/0x71
> > 
> > THis is a known issue. Not sure how to fix it though. Best bet is to
> > just disable spinlock debug.
> 
> Ugh ? You serious ?

I looked at it once. It's going to take some real rework to get it
right.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



