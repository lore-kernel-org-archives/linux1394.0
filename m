From: Ben Collins <bcollins@debian.org>
Subject: Re: Fw: 2.6.6-rc2 - debug/trace messages
Message-ID: <20040423152157.GT3647@phunnypharm.org>
References: <20040423021857.2377273c.akpm@osdl.org>
Mime-Version: 1.0
In-Reply-To: <20040423021857.2377273c.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 23 08:56:05 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net, Robert Gadsdon <robert@rgadsdon2.giointernet.co.uk>

On Fri, Apr 23, 2004 at 02:18:57AM -0700, Andrew Morton wrote:
> 
> hpsb_listen_channel() holds spin_lock_irq(&host_info_lock) while
> calling into ohci_devctl()
> 
> Could I urge the 1394 developers to enable CONFIG_PREEMPT and
> CONFIG_DEBUG_SPINLOCK_SLEEP while testing their code?  It will
> pick these things up in a jiffy and the 1394 code does seem
> rather prone to repeating the same mistake...

I do have both of those, but I also don't do too much dv stuff, so it
doesn't bother me too much. I haven't had a chance to really look into
it much.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



