From: Ben Collins <bcollins@debian.org>
Subject: Re: in_atomic() abuse
Message-ID: <20040331130328.GJ13168@phunnypharm.org>
References: <20040331042442.179f555d.akpm@osdl.org>
Mime-Version: 1.0
In-Reply-To: <20040331042442.179f555d.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 31 05:11:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Mar 31, 2004 at 04:24:42AM -0800, Andrew Morton wrote:
> 
> Guys, this doesn't work:
> 
> 	int gfp_flags = (in_atomic() || irqs_disabled()) ? GFP_ATOMIC : GFP_KERNEL;
> 
> 	packet = kmem_cache_alloc(hpsb_packet_cache, gfp_flags);
> 
> in_atomic() only returns true inside spinlock if CONFIG_PREEMPT=y.  If
> CONFIG_PREEMPT=n, this code will schedule inside spinlock and can deadlock.

__might_sleep() does the same check. Can you suggest something better?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



