From: Erik Andersen <andersen@codepoet.org>
Subject: Re: [PATCH] enable cycle master
Message-ID: <20040401143550.GA12381@codepoet.org>
Reply-To: andersen@codepoet.org
References: <200403281528.i2SFS1La020816@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200403281528.i2SFS1La020816@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr  1 06:37:11 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun Mar 28, 2004 at 05:30:57PM +0200, Stefan Richter wrote:
> The attached patch is a partial bug fix. The IRM shall enable the
> cycle master if no busmanager is present. See IEEE 1394 sections
> 8.3.2.2.1, 8.4.2.6, and 8.5.2 for more information.
> 
> The if (host->node_id != root_node) is purely cosmetic, if (1)
> would work as well.
> 
> Still TODO: Detect the busmanager correctly. At present, the
> Linux stack never becomes aware of a busmanager. (The function
> that the attached patch adds is harmless if there is a busmgr
> present who is also enabling the cycle master.)
> 
> Please review and apply. You may want to apply it also to the
> linux-2.4 branch since it is a bug fix, if incomplete.

I tested your patch using 2.4.x.  I get "doh, someone wants to
mess with state set" messages that I did not see previously...  I
suspect the fact that csr.c ignores CSR_STATE_SET might have
something to do with it...

Using the card for which I originally made the host->busmgr_id ==
0x3f patch, I get a "the root node is not cycle master capable"
message and sbp2 times out trying to log into cold plugged
devices.  Using my original patch allows this to work (by never
setting the root node when there is no busmgr).  

 -Erik

--
Erik B. Andersen             http://codepoet-consulting.com/
--This message was written using 73% post-consumer electrons--



