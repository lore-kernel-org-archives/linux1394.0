From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] ohci1394: dma_pool_destroy while in_atomic() && irqs_disabled()
Message-ID: <20050211184307.GQ16141@conscoop.ottawa.on.ca>
References: <41FD498C.9000708@comcast.net> <20050130131723.781991d3.akpm@osdl.org> <41FD6478.9040404@comcast.net> <20050130150224.33299170.akpm@osdl.org> <41FD8796.2020509@comcast.net> <1108136133.4149.3.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1108136133.4149.3.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 11 10:48:17 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Parag Warudkar <kernel-stuff@comcast.net>, Andrew Morton <akpm@osdl.org>, linux-kernel@vger.kernel.org, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, Feb 11, 2005 at 10:35:33AM -0500, Dan Dennedy wrote:

> I am testing this patch in the same manner as you: exiting Kino capture.
> I am getting a similar error in a different location. Can you look into
> it, please?
> 
> Debug: sleeping function called from invalid context at mm/slab.c:2082
> in_atomic():1, irqs_disabled():1
>  [<c0119eb1>] __might_sleep+0xa1/0xc0
>  [<c0144914>] kmem_cache_alloc+0x64/0x80
>  [<c037f07b>] dma_pool_create+0x7b/0x190
>  [<e09ede32>] alloc_dma_rcv_ctx+0x1a2/0x400 [ohci1394]
>  [<e09eb239>] ohci_devctl+0x3d9/0x640 [ohci1394]
>  [<e0bc5d4e>] handle_iso_listen+0xee/0x160 [raw1394]
>  [<e0bc878e>] state_connected+0x2de/0x2f0 [raw1394]
>  [<e0bc884e>] raw1394_write+0xae/0xe0 [raw1394]
>  [<c015c80c>] vfs_write+0x14c/0x160
>  [<c015c8f1>] sys_write+0x51/0x80
>  [<c0102a39>] sysenter_past_esp+0x52/0x75

Does this happen on exit or on startup?  Looks like allocation problems,
which will be harder to fix, since you can't return to userland until
the allocation is complete.  AFAICT the correct fix is to use
finer-grained locks, hold them for less time, and not use _irq or
_irqsave unless necessary.  host_info_lock, in particular, is held for
far too long.

Jody

> 
> 
> 
> 
> -------------------------------------------------------
> SF email is sponsored by - The IT Product Guide
> Read honest & candid reviews on hundreds of IT Products from real users.
> Discover which products truly live up to the hype. Start reading now.
> http://ads.osdn.com/?ad_id=6595&alloc_id=14396&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



