From: Mathieu Chouquet-Stringer <mathieu@newview.com>
Subject: Re: sbp2 hanging
Message-ID: <20021211204328.GB2447@shookay.newview.com>
References: <20021211134801.A22766@nevermore.toe.doomcom.org> <200212112033.gBBKXBql003167@hirsch.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200212112033.gBBKXBql003167@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 11 12:44:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, gbritton@doomcom.org

On Wed, Dec 11, 2002 at 09:36:54PM +0100, Stefan Richter wrote:
> Do your SBP-2 devices work with the drivers of 2.4.19? (One way
> to get these is to check out the linux1394.org repo, rev 530,
> using the svn client.)
> 
> Are the problems dependent on module load parameters of ohci1394
> or sbp2? (modinfo ohci1394 sbp2)

Well, mine is recognized by 2.4.20 with some differences between hosts
(home and work machine). At home, I can use in every way except that when I
unplug it, the kernel oops (or invalid operation or null pointer, it
depends) but at work, the kernel usually crashes few minutes after I
mounted the disk.

Here's what I see though (enabled all the debug settings in the kernel),
the trace is almost identical on both machines:

Trace; d888e58a <[ieee1394]nodemgr_call_policy+17a/1c0>
Trace; c0133e0f <kfree+5f/b0>
Trace; d888e70f <[ieee1394]nodemgr_free_unit_directories+6f/90>
Trace; d888ecf1 <[ieee1394]nodemgr_remove_node+71/a0>
Trace; d888f9d7 <[ieee1394]__kstrtab_hpsb_make_readqpacket+13/20>
Trace; d88946e0 <[ieee1394]node_list+0/8>
Trace; d888ee53 <[ieee1394]nodemgr_node_probe_cleanup+43/50>
Trace; d888eeea <[ieee1394]nodemgr_node_probe+8a/b0>
Trace; d88946d0 <[ieee1394]nodemgr_serialize+0/10>
Trace; d888ef7a <[ieee1394]nodemgr_host_thread+6a/b0>
Trace; c01057ce <kernel_thread+2e/40>
Trace; d888ef10 <[ieee1394]nodemgr_host_thread+0/b0>

I'm going to try the latest 2.4 tree as suggested by yourself and will let
you know.
-- 
Mathieu Chouquet-Stringer              E-Mail : mathieu@newview.com
    It is exactly because a man cannot do a thing that he is a
                      proper judge of it.
                      -- Oscar Wilde



