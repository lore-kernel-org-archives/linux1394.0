From: Andrew Morton <akpm@osdl.org>
Subject: Re: New Oops at boot with 2.6.3-mm1
Message-Id: <20040218145449.513a54b2.akpm@osdl.org>
In-Reply-To: <1077143358.2731.57.camel@mischief.mahonia.com>
References: <1077143358.2731.57.camel@mischief.mahonia.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 18 14:59:02 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: mark@mahonia.com
Cc: linux1394-devel@lists.sourceforge.net

Ben, 2.6.3-mm1 is using your 1394 tree as of about twenty hours ago.


Mark McPherson <mark@mahonia.com> wrote:
>
> Hi Andrew,
> 
> Apologies for emailing this information directly.  Haven't spotted this
> on LKML yet.
> 
> System is a Shuttle SN41G2, Shuttle FN-41 mainboard, Nforce2 chipset
> with 1 Gb memory, Barton 2500.  It's been quite stable for months. 
> All's well up through 2.6.3-rc3-mm1 and 2.6.3, but when I build
> 2.6.3-mm1, at boot I see:
> 
> ----------------------------------------------------------------
> 
> Unable to handle kernel NULL pointer dereference at virtual address
> 00000000
> 
> printing eip:
> *pde = 0000 0000
> Oops:  0000 [#1]
> PREEMPT
> cpu: 0
> EIP:0060:[<c02723e7>] Not tainted VLI
> EFLAGS: 00010292
> EIP is at sbp2_host_reset+0x17/0x30
> eax: 00000000  ebx: c03b0a40  ecx: c03e4000  edx: 00000000
> esi: f7d90000  edi: 00000001  ebp: 00010000  esp: c03e5dc8
> ds: 007b  es: 007b  ss:0068
> 
> Process swapper (pid: 0, threadinfo=c03e4000 task=c0361a60)
> 
> Stack: 
> e03b0a40 f7d98000 c025f265 f7d98000 00000285 00000001 c0269d29 f7d98000
> 00000001 00000001 ffffffff ffffffff c012d4bf 00000001 f7d98000 f7dec3e0
> 04000001 00000000 003e5e5c c010e96a 00000016 f7d99e5c c03e5e5c c03e4000
> 
> Call Trace:
> [<co25f265>] highlevel_host_reset+0x75/0x80
> [<c0269d29>] ohci_irq_handler+0x2a9,0x980
> [<c012d4bf>] do_timer+0xdf/0xf0
> [<c010e96a>] handle_IRQ_event+0x3a/0x70
> [<c010ed01>] doIRQ+0x91,0x130
> [<c02e2d40>] common_interrupt+ox18,0x20
> [<c0266eef>] set_phy_reg+0x6f/0xd0
> [<c014242f>] mempool_free+0x4f/0xb0
> [<c025dc90>] delayed_reset_bus+0x0/0xc0
> [<c0267eb6>] ohci_devctl+0x76/0x640
> [<c02660f7>] csr1212_fill_cache+0x97/0x100
> [<c025dc40>] delayed_reset_bus+0x0/0xd0
> [<c025dcf4>] hpsb_reset_bus+0x35/0x40
> [<c025dcf4>] delayed_reset_bus+0x0/0xd0
> [<c012d2d4>] run_timer_softirq+0xd4/0x1d0
> [<c0128e50>] do_soft_irq+0x90/0xa0
> [<c010ed6d>] do_IRQ+0xfd/0x130
> [<c0107000>] rest_init+0x0/0x60
> [<c010b053>] default_idle+0x23/0x30
> [<c010b0bc>] cpu_idle+0x2c/0x40
> [<c03e675d>] start_kernel+0x16d/0x190
> [<c03e6480>] unknown_bootoption+0x0/0x120
> 
> Code:  33 eb ff b8 f4 ff ff ff ff eb d7 8d 76 00 8d bc 27 00 00 00 00 83
> ec 08 8b 44 24 0c c7 04 24 40 0a 3b c0 89 49 24 04 e8 99 bd fe ff <8b>
> 40 04 89 44 24 0c 83 c4 08 e9 5a cf fd ff 8d 76 00 8d bc 27
> 
> <0> kernel panic: Fatal exception in interrupt
> In interrupt - not syncing
> 
> -------------------------------------------------------------
> 
> I should note that booting via a grub console -- with no boot options
> being passed -- produces the same oops.
> 
> Neither turning off ACPI nor disabling APICs affects it.  Disabling sbp2
> allows a boot without errors.  Re-enabling sbp2 brings back the Oops. 
> Haven't tried reverting the 1394 patch yet.  Didn't see any
> sbp2-specific patches outside the big 1394 update patch.
> 
> Please excuse any inconsistencies as it's all hand-transcribed.
> 
> Happy to provide any additional info, try patches, buy you a decent beer
> if you come to PDX to visit OSDL (I'm in Beaverton).  .config is
> attached.
> 
> Many thanks for your good work.
> 
> Cheers,
> Mark
> 



