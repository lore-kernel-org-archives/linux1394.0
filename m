From: Ben Collins <bcollins@debian.org>
Subject: Re: Fw: [Bugme-new] [Bug 2553] New: Loading Firewire driver causes badness
Message-ID: <20040421125022.GP3647@phunnypharm.org>
References: <20040420201130.3280b57f.akpm@osdl.org>
Mime-Version: 1.0
In-Reply-To: <20040420201130.3280b57f.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 21 06:22:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net

This is from mdelay(1). What are we supposed to use in place of mdelay
to avoid this BUG()?

> Apr 20 22:29:49 screamer kernel:  [<c02bd956>] get_phy_reg+0x116/0x120
> Apr 20 22:29:49 screamer kernel:  [<c01066a4>] do_IRQ+0xb4/0x130
> Apr 20 22:29:49 screamer kernel:  [<c02be69c>] ohci_devctl+0x5c/0x5d0

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



