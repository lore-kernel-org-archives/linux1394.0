From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] 18/34: ieee1394/video1394: replace interruptible_sleep_on() with wait_event_interruptible()
Message-ID: <20050215004237.GI9231@conscoop.ottawa.on.ca>
References: <20050126001044.GL12649@us.ibm.com> <20050215002049.GH9231@conscoop.ottawa.on.ca> <20050215003209.GB2403@us.ibm.com>
Mime-Version: 1.0
In-Reply-To: <20050215003209.GB2403@us.ibm.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 14 16:46:55 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Nishanth Aravamudan <nacc@us.ibm.com>
Cc: linux1394-devel@lists.sourceforge.net, kernel-janitors@lists.osdl.org

On Mon, Feb 14, 2005 at 04:32:09PM -0800, Nishanth Aravamudan wrote:
> [...]
> 
> I will look into it, but from a cursory glance, the #if 1 case uses
> locking around the sleep, which is currently not supported by
> wait_event*(). I have sent a patch to LKML regarding this issue and the
> need, perhaps, for alternative wait_event*() style functions, such as
> ones that accept locks as parameters.

In my copy, it _unlocks_ around the sleep.  I don't see why this
couldn't be done with wait_event_interruptible (unlock, wait, lock).
Can you produce a patch with that?  I'll find a video1394 user to test
it.

Thanks,
Jody

> 
> Any suggestions?
> 
> Thanks,
> Nish
> 
> 
> -------------------------------------------------------
> SF email is sponsored by - The IT Product Guide
> Read honest & candid reviews on hundreds of IT Products from real users.
> Discover which products truly live up to the hype. Start reading now.
> http://ads.osdn.com/?ad_id=6595&alloc_id=14396&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



