Message-ID: <43C572AF.8000206@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: mdelay in ohci1394's interrupt handler (was Re: Init failure)
References: <43A4A8D1.2060906@eagercon.com>
In-Reply-To: <43A4A8D1.2060906@eagercon.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 11 13:05:04 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Michael Eager <eager@eagercon.com>

Michael Eager wrote to linux1394-user on 2005-12-18:
> I'm running FC3 2.6.12-1.1381_FC3smp.  During boot, I
> get the following messages:
> 
> ieee1394: Initialized config rom entry `ip1394'
> ohci1394: $Rev: 1250 $ Ben Collins <bcollins@debian.org>
> ohci1394: fw-host0: Unexpected PCI resource length of 1000!
> ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[177]  
> MMIO=[f3000000-f30007ff]  Ma
> x Packet=[1024]
> . . .
> Badness in ohci_hw_csr_reg at drivers/ieee1394/ohci1394.c:3185 (Not 
> tainted)
>  [<f8a5bd10>] ohci_hw_csr_reg+0xad/0xaf [ohci1394]
>  [<f8aacd1c>] host_reset+0x11a/0x126 [ieee1394]
>  [<f8aac529>] highlevel_host_reset+0x3b/0x49 [ieee1394]
>  [<f8a5abe3>] ohci_irq_handler+0x580/0x71d [ohci1394]
>  [<c01431b0>] handle_IRQ_event+0x31/0x62
>  [<c014329f>] __do_IRQ+0xbe/0x10f
>  [<c0106570>] do_IRQ+0x50/0x89
>  =======================

When searching the web for "Badness in ohci_hw_csr_reg" I got the 
impression it might be a specific problem of Fedora/RedHat kernels. But 
when looking through the code, it looks actually like a general problem.

The full call trace is actually ohci_irq_handler -> hpsb_selfid_complete 
-> highlevel_host_reset -> host_reset -> {ohci_}hw_csr_reg -> mdelay(1) 
-> WARN_ON(in_irq...).

So the "Badness" message is just a warning about a "suboptimal" 
implementation, i.e. calling mdelay while in an interrupt handler. At 
least it does not mean something critical like corruption kernel memory.

mdelay(1) is a 1 ms long busy loop and may be called up to 100 times by 
ohci1394_hw_csr_reg. Interrupt handlers arew supposed to finish as 
quickly as possible. Work which requires more time should be done 
outside of interrupt handlers as far as possible.

csr.c::host_reset uses {ohci_}hw_csr_reg to allocate channel 31 which is 
the default broadcast channel. This is only done if the local node is 
IRM. Question to the fellow 1394 developers: Couldn't/ shouldn't we move 
this functionality into nodemgr?

(If yes, the same code should be removed from csr.c::add_host. 
hw_csr_reg is also called from csr.c's ARM callbacks but is never called 
for ohci1394 hosts AFAIU because they handle respective registers 
autonomously in hardware.)
-- 
Stefan Richter
-=====-=-==- ---= -=-==
http://arcgraph.de/sr/



