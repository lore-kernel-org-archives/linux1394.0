From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] 18/34: ieee1394/video1394: replace interruptible_sleep_on() with wait_event_interruptible()
Message-ID: <20050303220752.GS1111@conscoop.ottawa.on.ca>
References: <20050222172902.GV9231@conscoop.ottawa.on.ca> <20050222173733.GB2711@us.ibm.com>
Mime-Version: 1.0
In-Reply-To: <20050222173733.GB2711@us.ibm.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar  3 14:09:43 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Nishanth Aravamudan <nacc@us.ibm.com>
Cc: linux1394-devel@lists.sourceforge.net, kernel-janitors@lists.osdl.org

On Tue, Feb 22, 2005 at 09:37:33AM -0800, Nishanth Aravamudan wrote:
> On Tue, Feb 22, 2005 at 12:29:02PM -0500, Jody McIntyre wrote:
> > Please add a Signed-off-by: line.
> 
> Will do, I just wanted to get you a patch to test first. If it works,
> I'll send an "official" one :)

It's been over a week and nobody's reported any problems with your
patch.  Please send an "official" one and I will apply it.

Thanks,
Jody

> 
> > (more comments below)
> 
> <snip>
> 
> > > +			if (signal_pending(current)) {
> > 
> > Extra {.
> 
> Whoops, thanks for the catch. Let us know how the testing goes...
> 
> -Nish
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



