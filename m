From: Mathieu Chouquet-Stringer <mathieu@newview.com>
Subject: Re: sbp2 hanging
Message-ID: <20021211205701.GA5623@shookay.newview.com>
References: <20021211134801.A22766@nevermore.toe.doomcom.org> <200212112033.gBBKXBql003167@hirsch.in-berlin.de> <20021211204328.GB2447@shookay.newview.com>
Mime-Version: 1.0
In-Reply-To: <20021211204328.GB2447@shookay.newview.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 11 12:58:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, gbritton@doomcom.org

On Wed, Dec 11, 2002 at 03:43:28PM -0500, Mathieu Chouquet-Stringer wrote:
> Trace; d888e58a <[ieee1394]nodemgr_call_policy+17a/1c0>
> Trace; c0133e0f <kfree+5f/b0>
> Trace; d888e70f <[ieee1394]nodemgr_free_unit_directories+6f/90>
> Trace; d888ecf1 <[ieee1394]nodemgr_remove_node+71/a0>
> Trace; d888f9d7 <[ieee1394]__kstrtab_hpsb_make_readqpacket+13/20>
> Trace; d88946e0 <[ieee1394]node_list+0/8>
> Trace; d888ee53 <[ieee1394]nodemgr_node_probe_cleanup+43/50>
> Trace; d888eeea <[ieee1394]nodemgr_node_probe+8a/b0>
> Trace; d88946d0 <[ieee1394]nodemgr_serialize+0/10>
> Trace; d888ef7a <[ieee1394]nodemgr_host_thread+6a/b0>
> Trace; c01057ce <kernel_thread+2e/40>
> Trace; d888ef10 <[ieee1394]nodemgr_host_thread+0/b0>

Forgot to say that the traces were almost always the same but the kernel is
really oopsing in:
>>EIP; c01346d0 <kmem_cache_free_one+a0/210>   <=====

-- 
Mathieu Chouquet-Stringer              E-Mail : mathieu@newview.com
    It is exactly because a man cannot do a thing that he is a
                      proper judge of it.
                      -- Oscar Wilde



