From: Andrew Morton <akpm@osdl.org>
Subject: Re: 2.6.5-rc3-mm1
Message-Id: <20040330213715.678ec46f.akpm@osdl.org>
In-Reply-To: <1080710943.4050.7.camel@blaze.homeip.net>
References: <1080710943.4050.7.camel@blaze.homeip.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 30 21:38:04 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Paul Blazejowski <paulb@blazebox.homeip.net>, Ben Collins <bcollins@debian.org>

Paul Blazejowski <paulb@blazebox.homeip.net> wrote:
>
> Hello Andrew,
> 
> This shows up on NForce2 board.
> 
> Linux version 2.6.5-rc3-mm1 (root@blaze) (gcc version 3.3.3) #1 Tue Mar
> 30 14:40:20 EST 2004
> 
> from dmesg:
> 
> ...
>
> ohci_hcd 0000:00:02.1: irq 22, pci mem 438ff000
> Badness in get_phy_reg at drivers/ieee1394/ohci1394.c:238
> Call Trace:
>  [<4381310e>] get_phy_reg+0x10e/0x120 [ohci1394]
>  [<43813f3c>] ohci_devctl+0x5c/0x5d0 [ohci1394]
>  [<02114a54>] delay_pmtmr+0x14/0x20
>  [<43816058>] ohci_irq_handler+0x588/0x830 [ohci1394]
>  [<0212827f>] do_timer+0xdf/0xf0
>  [<0210ac2a>] handle_IRQ_event+0x3a/0x70
>  [<0210b005>] do_IRQ+0xd5/0x1b0

Guys, is there anything we can do about that mdelay-in-hard-IRQ, or should
I just make this warning go away?




