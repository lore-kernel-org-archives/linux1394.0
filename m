From: Andrew Morton <akpm@osdl.org>
Subject: in_atomic() abuse
Message-Id: <20040331042442.179f555d.akpm@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 31 04:25:24 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Guys, this doesn't work:

	int gfp_flags = (in_atomic() || irqs_disabled()) ? GFP_ATOMIC : GFP_KERNEL;

	packet = kmem_cache_alloc(hpsb_packet_cache, gfp_flags);

in_atomic() only returns true inside spinlock if CONFIG_PREEMPT=y.  If
CONFIG_PREEMPT=n, this code will schedule inside spinlock and can deadlock.




