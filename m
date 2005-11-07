Message-ID: <436FE394.4070103@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: inappropriate use of in_atomic()
References: <20050310204006.48286d17.akpm@osdl.org> <20051107212713.GS14318@conscoop.ottawa.on.ca>
In-Reply-To: <20051107212713.GS14318@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov  7 15:32:25 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote:
> (trimmed CC list)
> 
> On Thu, Mar 10, 2005 at 08:40:06PM -0800, Andrew Morton wrote:
> 
>>[...]
>>
>>Consequently the use of in_atomic() in the below files is probably
>>deadlocky if CONFIG_PREEMPT=n:
>>
>>	drivers/ieee1394/ieee1394_transactions.c
> 
> 
> We should fix this.

A memory like an elephant. But yes, I too felt somewhat uneasy when I 
came across this if/else in ieee1394_transactions.c recently. :-)

> As far as I can see (feel free to check), the only place where this
> matters is in sbp2.  Every other path to hpsb_get_tlabel() will not be
> called while atomic.

I haven't checked the other drivers thoroughly yet. A superficial look 
at lxr.linux.no seems reassuring --- except for eth1394 which I don't 
comprehend yet.

> The easiest fix I can think of (which I don't especially like) is to
> add a flag to hpsb_make_writepacket, which is then passed to
> hpsb_get_tlabel, indicating that the function may not sleep.

I think from API management POV, we might as well deprecate and 
eliminate use of any of these functions and of their callers in atomic 
context.

Should there still be need for some of this functionality in atomic 
context, an as lean as possible split infrastructure for in-atomic use 
should be considered. I.e. convert existing exported functions to 
wrappers around replacement fuctions with additional in-atomic flag.

However, as the discussion about sbp2 has shown...

> Probably better would be to use a work entry or something, as mentioned
> in the "sbp2: sbp2util_node_write_no_wait failed" thread.  We'd also
> have to do it for sbp2_agent_reset.

...it seems rather questionable to me to start transactions from atomic 
context in the first place. (But then, eth1394 is still a question mark 
to me.)

At this point --- having thought about it but not begun to implement it 
:-) --- it seems kind of obvious to me that at least sbp2's in-atomic 
usage of hpsb_get_tlabel and its callers has to be eliminated. And yes, 
this is also true for sbp2_agent_reset. And there is even hope we get it 
done very soon. :-)
-- 
Stefan Richter
-=====-=-=-= =-== -=---
http://arcgraph.de/sr/



