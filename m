From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [patch 2/2] sbp2: fix hang on unload
Message-ID: <20050223233607.GU1111@conscoop.ottawa.on.ca>
References: <200502230958.j1N9wcMA020943@shell0.pdx.osdl.net> <20050223220134.GR1111@conscoop.ottawa.on.ca> <20050223145646.460c15c3.akpm@osdl.org>
Mime-Version: 1.0
In-Reply-To: <20050223145646.460c15c3.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 23 15:38:24 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: hugang@soulinfo.com, linux1394-devel@lists.sourceforge.net

(ccing linux1394-devel in case someone there knows...)

On Wed, Feb 23, 2005 at 02:56:46PM -0800, Andrew Morton wrote:
> 
> You replied, but forgot to type anything ;)

Damn, I wonder where that message went :(

> > > From: Hu Gang <hugang@soulinfo.com>
> > > 
> > > This is an untested fix for sbp2 based on Parag Warudkar's recently-merged
> > > fix for raw1394.

I don't want to accept this patch without either someone who can
reproduce the problem or an explanation of why it's a problem.  I spent
some time looking through the code today and can't see any reason why
ordering of hpsb_unregister_protocol and hpsb_unregister_highlevel
would matter.  I also don't experience any hangs when removing sbp2, and
couldn't even reproduce Parag's raw1394 bug.  Accepting a fix for
something that may not even be a problem seems unwise.

Jody

> > > 
> > > On Sun, Feb 06, 2005 at 02:41:15PM -0500, Parag Warudkar wrote:
> > > > I was seeing rmmod getting stuck consistently in D state while removing
> > > > raw1394. Looking at raw1394.c:cleanup_raw1394 - the order of doing
> > > > things seemed incorrect to me after comparing other places in raw1394.c
> > > > which do the same thing but with a different order.
> > > > 
> > > > bash          R  running task       0  4319   3884                3900
> > > > (NOTLB)
> > > > rmmod         D 0000008428792a16     0  4490   3900
> > > > (NOTLB)
> > > > ffff81001cff9dd8 0000000000000082 0000000000000000 0000000100000000
> > > >        0000007400000000 ffff8100211c9070 000000000000097b
> > > > ffff81002c8a2800
> > > >        ffffffff80397c97 ffff81002b6f9360
> > > > Call Trace:<ffffffff80379d25>{__down+421}
> > > > <ffffffff80133510>{default_wake_function+0}
> > > >        <ffffffff8037cd8c>{__down_failed+53}
> > > > <ffffffff801c0e40>{generic_delete_inode+0}
> > > >        <ffffffff8029e540>{.text.lock.driver+5}
> > > > <ffffffff885a8260>{:raw1394:cleanup_raw1394+16}
> > > >        <ffffffff8015eb31>{sys_delete_module+497}
> > > > <ffffffff8021a692>{__up_write+514}
> > > >        <ffffffff80183efb>{sys_munmap+107} <ffffffff8010ecda>{system_call
> > > > +126}
> > > > 
> > > > Attached patch fixes the rmmod raw1394 hang.
> > > 
> > > Signed-off-by: Andrew Morton <akpm@osdl.org>
> > > ---
> > > 
> > >  25-akpm/drivers/ieee1394/sbp2.c |    4 ++--
> > >  1 files changed, 2 insertions(+), 2 deletions(-)
> > > 
> > > diff -puN drivers/ieee1394/sbp2.c~sbp2-fix-hang-on-unload drivers/ieee1394/sbp2.c
> > > --- 25/drivers/ieee1394/sbp2.c~sbp2-fix-hang-on-unload	Wed Feb  9 13:53:00 2005
> > > +++ 25-akpm/drivers/ieee1394/sbp2.c	Wed Feb  9 13:53:00 2005
> > > @@ -2851,9 +2851,9 @@ static void __exit sbp2_module_exit(void
> > >  {
> > >  	SBP2_DEBUG("sbp2_module_exit");
> > >  
> > > -	hpsb_unregister_protocol(&sbp2_driver);
> > > -
> > >  	hpsb_unregister_highlevel(&sbp2_highlevel);
> > > +
> > > +	hpsb_unregister_protocol(&sbp2_driver);
> > >  }
> > >  
> > >  module_init(sbp2_module_init);
> > > _
> > 
> > -- 

-- 



