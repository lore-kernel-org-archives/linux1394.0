Message-ID: <3E8B933A.1050202@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: affect of plugging/unplugging running isoc apps
References: <3E8B125E.2010408@keyww.com> <20030402133126.A13127@morpheus> <3E8B8B34.7080004@keyww.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  2 17:53:30 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

Griggs, Travis wrote:

A little more data...


> 
> 4) Dan, you mentioned that the send AND receive contexts freeze up on
> bus reset. I'm only seeing the transmission ones affected. At least I
> think. I've only had to add a reset handler to howdysend for hotplugs to
> properly resume transmission. We'll see what happens in the 2 CPU scenario.

Seems to work fine in the 2 CPU scenario too. I did not have to change 
howdyget to have it resume correctly.

> 
> 5) Finally, my handler is calling the iso_shutdown, and then xmit_int
> and xmit_start. I haven't tried doing just a stop and a start. I'll try
> that in a second. My real point, is that I'm only vaguely recalling that
> the shutdown is the parallel for the init... Is there any way we could
> begin to put some documentation together for the raw1394 apis. They've
> remained pretty stable for a while now. I'd be happy to try and even
> write some of the documentation; may problem is in not knowing where to
> start. A free format wiki would be the coolest. I've never written a man
> page before, but am willing to do a poor but first stab at them, if
> someone points me to how.

I tried the just doing a stop and then start. That was not sufficient 
(in either single or dual CPU tests)

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




