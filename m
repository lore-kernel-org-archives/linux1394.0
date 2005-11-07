From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: inappropriate use of in_atomic()
Message-ID: <20051107212713.GS14318@conscoop.ottawa.on.ca>
References: <20050310204006.48286d17.akpm@osdl.org>
Mime-Version: 1.0
In-Reply-To: <20050310204006.48286d17.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov  7 13:29:00 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>

(trimmed CC list)

On Thu, Mar 10, 2005 at 08:40:06PM -0800, Andrew Morton wrote:
> 
> [...]
> 
> Consequently the use of in_atomic() in the below files is probably
> deadlocky if CONFIG_PREEMPT=n:
> 
> 	drivers/ieee1394/ieee1394_transactions.c

We should fix this.

As far as I can see (feel free to check), the only place where this
matters is in sbp2.  Every other path to hpsb_get_tlabel() will not be
called while atomic.

The easiest fix I can think of (which I don't especially like) is to
add a flag to hpsb_make_writepacket, which is then passed to
hpsb_get_tlabel, indicating that the function may not sleep.

Probably better would be to use a work entry or something, as mentioned
in the "sbp2: sbp2util_node_write_no_wait failed" thread.  We'd also
have to do it for sbp2_agent_reset.

Stefan, you know sbp2 better than I do.. any thoughts on this?

Cheers,
Jody



