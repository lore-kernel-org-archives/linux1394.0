From: Andrew Morton <akpm@osdl.org>
Subject: Re: in_atomic() abuse
Message-Id: <20040331110918.172693d7.akpm@osdl.org>
In-Reply-To: <20040331130328.GJ13168@phunnypharm.org>
References: <20040331042442.179f555d.akpm@osdl.org>
	<20040331130328.GJ13168@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 31 11:10:03 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Ben Collins <bcollins@debian.org> wrote:
>
> On Wed, Mar 31, 2004 at 04:24:42AM -0800, Andrew Morton wrote:
> > 
> > Guys, this doesn't work:
> > 
> > 	int gfp_flags = (in_atomic() || irqs_disabled()) ? GFP_ATOMIC : GFP_KERNEL;
> > 
> > 	packet = kmem_cache_alloc(hpsb_packet_cache, gfp_flags);
> > 
> > in_atomic() only returns true inside spinlock if CONFIG_PREEMPT=y.  If
> > CONFIG_PREEMPT=n, this code will schedule inside spinlock and can deadlock.
> 
> __might_sleep() does the same check.

Yup, but that's just debug stuff.  might_sleep() is less useful when
CONFIG_PREEMPT is unset.

> Can you suggest something better?

No, there is no way of telling whether you are called under spinlock if
!CONFIG_PREEMPT.  Some choices are to use GFP_ATOMIC unconditionally, or to
make the caller pass the gfp_flags into that function, or to rethink the
code more fundamentally.



