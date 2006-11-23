Message-ID: <4565FF57.6010600@s5r6.in-berlin.de>
Date: Thu, 23 Nov 2006 21:06:47 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [ieee1394] Consolidate driver registering
References: <1164308388.5331.83.camel@gullible>	
	<4565FA2E.3000802@s5r6.in-berlin.de>
	<1164311918.5331.92.camel@gullible>
In-Reply-To: <1164311918.5331.92.camel@gullible>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <ben.collins@ubuntu.com>
Cc: linux1394-devel@lists.sourceforge.net

Ben Collins wrote:
> On Thu, 2006-11-23 at 20:44 +0100, Stefan Richter wrote:
>> There is already a patch by Olaf Hering in linux1394-git which adds the
>> module link:
...
> Can you revert that patch in preference to mine?

I'll do that.

> Seems to make more
> sense to keep things in one place, nice and tidy. It's also consistent
> with other busses in the kernel that have this sort of registering
> paradigm.
> 
>> So, is the API free for change now, like most other in-kernel APIs?
> 
> Kernel side API is never stable :) Seriously, any modules that consider
> themselves stable enough to depend on a stable ieee1394 kernel side API,
> need to be in our tree anyway.

Good. I'm relieved. :-)
-- 
Stefan Richter
-=====-=-==- =-== =-===
http://arcgraph.de/sr/



