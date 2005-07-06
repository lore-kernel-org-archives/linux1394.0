Subject: Re: iso recv quit working :(
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3f59229ba87ffbcd66dfea40540b6af5@key.net>
References: <3f59229ba87ffbcd66dfea40540b6af5@key.net>
Message-Id: <1120677127.29518.13.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  6 12:15:29 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

What is your Rev? I made a bad checkin sometime Friday, that applied
some of the validation rules to recv instead of xmit. It was fixed later
that evening.

On Wed, 2005-07-06 at 11:28 -0700, Travis Griggs wrote:
> Somewhere in trying to track changes to get to a stable version of 
> Dan's fixes for the isoch xmit stuff, I think I went far with either 
> the driver, and not far enough with the library, or vice versa. Because 
> I'm getting "Resource temporarily unavailable" errors out 
> loop_iterate(). Grok/google-ing around a little, I'm guessing this has 
> something to do with the EAGAIN/EINVAL changes that were going on, and 
> that I ended up astraddle of them somehow. I'm rebuilding with latest 
> versions now in hopes it will go away.
> 
> Does my guess as to why recv's quit working sound reasonable though? 
> xmit is working fine.
> 
> --
> Travis Griggs
> Objologist
> One man's blue plane is another man's pink plane.
> 
> 
> -----------------------------------------
> DISCLAIMER: This email is bound by the terms and conditions described
> at
> http://www.key.net/disclaimer.htm
> 
> 
> 
> -------------------------------------------------------
> SF.Net email is sponsored by: Discover Easy Linux Migration Strategies
> from IBM. Find simple to follow Roadmaps, straightforward articles,
> informative Webcasts and more! Get everything you need to get up to
> speed, fast. http://ads.osdn.com/?ad_id=7477&alloc_id=16492&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




