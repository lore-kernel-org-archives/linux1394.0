From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] 18/34: ieee1394/video1394: replace interruptible_sleep_on() with wait_event_interruptible()
Message-ID: <20050215220340.GN9231@conscoop.ottawa.on.ca>
References: <20050215013420.GJ9231@conscoop.ottawa.on.ca> <20050215181811.GA2377@us.ibm.com>
Mime-Version: 1.0
In-Reply-To: <20050215181811.GA2377@us.ibm.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 15 18:32:25 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Nishanth Aravamudan <nacc@us.ibm.com>
Cc: linux1394-devel@lists.sourceforge.net, kernel-janitors@lists.osdl.org

On Tue, Feb 15, 2005 at 10:18:11AM -0800, Nishanth Aravamudan wrote:

> I am not sure if you have seen some of the discussion (under the
> subject: "[RFC UPDATE PATCH] add wait_event_*_lock() functions and
> comments") on LKML regarding these macros. Does Arnd's proposal to fix
> video1394 seem reasonable? I can throw up a patch, if you'd like to
> test.

I just read it now.  Arnd's suggestion looks like it will work.  I
thought of something similar while reading the thread and his code looks
correct.  If you have time to make a patch, I'll find some video1394
users to test it.

Thanks,
Jody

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



