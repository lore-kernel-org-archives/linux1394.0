Message-ID: <48CC14F1.8020304@s5r6.in-berlin.de>
Date: Sat, 13 Sep 2008 21:30:57 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/3] firewire: Move iso header processing to user context
References: <1219726078.9741.20.camel@pisces.mit.edu>	<48CB7965.4050409@s5r6.in-berlin.de>
	<1221326071.3323.6.camel@pisces.mit.edu>
In-Reply-To: <1221326071.3323.6.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> On Sat, 2008-09-13 at 10:27 +0200, Stefan Richter wrote:
>> The warnings go away if the target pointer casts are annotated as such:
>>
>> 	if (ctx->base.header_size > 0)
>> 		res |= __put_user(__swab32(*(u32 *) (p + 4)),
>> 				(u32 __user *) (ctx->header + i));
...
> Yeah, that looks better.  I wonder why I didn't get the same warnings.

Hmm, I don't know.  It's sparse-0.4.1 here, and make C=1 ... (no extra 
check flags) brings this up in 2.6.26.x.
-- 
Stefan Richter
-=====-==--- =--= -==-=
http://arcgraph.de/sr/



