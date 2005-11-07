From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: inappropriate use of in_atomic()
Message-ID: <20051108012818.GX14318@conscoop.ottawa.on.ca>
References: <20050310204006.48286d17.akpm@osdl.org> <20051107212713.GS14318@conscoop.ottawa.on.ca> <436FE394.4070103@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <436FE394.4070103@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov  7 17:31:20 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net

On Tue, Nov 08, 2005 at 12:30:28AM +0100, Stefan Richter wrote:
> 
> A memory like an elephant. But yes, I too felt somewhat uneasy when I 
> came across this if/else in ieee1394_transactions.c recently. :-)

If by "memory" you mean "inbox" :)

> >As far as I can see (feel free to check), the only place where this
> >matters is in sbp2.  Every other path to hpsb_get_tlabel() will not be
> >called while atomic.
> 
> I haven't checked the other drivers thoroughly yet. A superficial look 
> at lxr.linux.no seems reassuring --- except for eth1394 which I don't 
> comprehend yet.

I'm not worried about eth1394.  That function is (eventually) called
from the network scheduler (usually) - definately not atomic!

> I think from API management POV, we might as well deprecate and 
> eliminate use of any of these functions and of their callers in atomic 
> context.
> 
> Should there still be need for some of this functionality in atomic 
> context, an as lean as possible split infrastructure for in-atomic use 
> should be considered. I.e. convert existing exported functions to 
> wrappers around replacement fuctions with additional in-atomic flag.

True.  I'm hoping we can get away with not having _any_ atomic-safe
versions of these functions.

> [...]

> At this point --- having thought about it but not begun to implement it 
> :-) --- it seems kind of obvious to me that at least sbp2's in-atomic 
> usage of hpsb_get_tlabel and its callers has to be eliminated. And yes, 
> this is also true for sbp2_agent_reset. And there is even hope we get it 
> done very soon. :-)

OK, let's try that.  Let me know if you start working on this, and I'll
do likewise (not sure when I'll have time, but "soon" seems likely :)

Cheers,
Jody

> -- 
> Stefan Richter
> -=====-=-=-= =-== -=---
> http://arcgraph.de/sr/

-- 



