From: Andrew Morton <akpm@osdl.org>
Subject: Re: Fw: [Bugme-new] [Bug 2553] New: Loading Firewire driver causes
 badness
Message-Id: <20040421082551.00b5c49c.akpm@osdl.org>
In-Reply-To: <20040421125022.GP3647@phunnypharm.org>
References: <20040420201130.3280b57f.akpm@osdl.org>
	<20040421125022.GP3647@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 21 08:27:02 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Ben Collins <bcollins@debian.org> wrote:
>
> This is from mdelay(1). What are we supposed to use in place of mdelay
> to avoid this BUG()?
> 
> > Apr 20 22:29:49 screamer kernel:  [<c02bd956>] get_phy_reg+0x116/0x120
> > Apr 20 22:29:49 screamer kernel:  [<c01066a4>] do_IRQ+0xb4/0x130
> > Apr 20 22:29:49 screamer kernel:  [<c02be69c>] ohci_devctl+0x5c/0x5d0

Oh, sorry.  That's the debug patch in -mm.   I was asleep.

This functions is the only reported sinner - I'll just drop the patch.



