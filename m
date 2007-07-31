Message-ID: <46AF7716.4030805@s5r6.in-berlin.de>
Date: Tue, 31 Jul 2007 19:53:26 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH update] firewire: fw-sbp2: sanitize list handling
References: <tkrat.5b5d4afd766f775e@s5r6.in-berlin.de>	
	<tkrat.794e8bbb5708ce25@s5r6.in-berlin.de>	
	<tkrat.24409029c8b9f9e7@s5r6.in-berlin.de>
	<59ad55d30707310804r61f8f68bk282e9b9943106e83@mail.gmail.com>
In-Reply-To: <59ad55d30707310804r61f8f68bk282e9b9943106e83@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> On 7/28/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>> Date:
>> From: Stefan Richter <stefanr@s5r6.in-berlin.de>
>> Subject: firewire: fw-sbp2: sanitize list handling
>>
>>   - The ORB list iteration unsafely removed list items under itself.
> 
> No, not unsafely: we remove the item and then *always* break out of
> the loop.  There is nothing unsafe about it, and list_for_each_safe()
> is a more expensive looping construct that we don't need here.

Right.  That's me at 01:50:37.  And possibly at one or another daytime too.

>>   - The "ORB found" logic relied on implementation details of
>>     list_for_each_entry and was unreadable.
> 
> I don't know about unreadable.  If this was an integer loop running
> from 0 to, say, num_orbs, checking i == num_orbs to see whether we
> iterated through the loop without finding anything would be clear.
> The check here is equivalent. To me, using the 'found'  variable is
> extra work, duplicating state information we already have.  Anyway...
> a lot of loops in the kernel do this, so I guess this one is me
> against the world...

For me, list_for_each_entry is opaque.  Of course I know where to find
the implementation, and it is unlikely to change.

Whether your way is the better one to check the after-loop state, from
the compiler's and machine's point of view rather than mine, is another
question.  On i586, gcc 4.1.2, fw-sbp2.o is exactly the same size with
yours and mine check, but I don't know about the assembler output.

Anyway, it's no big deal.  You are author and maintainer combined, hence
you overrule me.  This time.  ;-)
-- 
Stefan Richter
-=====-=-=== -=== =====
http://arcgraph.de/sr/



