Message-ID: <33505.192.91.147.35.1114440747.squirrel@192.91.147.35>
In-Reply-To: <57962.192.91.147.35.1114176854.squirrel@192.91.147.35>
References: <57962.192.91.147.35.1114176854.squirrel@192.91.147.35>
Subject: Re: What exactly does 'processing is probably too slow' mean?
From: "Brian Wagener" <brian@forceconstant.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 25 07:53:35 2005
Content-Type: text/plain;charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Nobody knows the answer to this?  Maybe Ben or Andres?

My questions are
why does needing to wake up the dma context mean processing is too slow,
and if there is anything I can do to make this work on my 400mhz platform.
Thanks,
Brian


> I am using a 400Mhz PC104 board, to control 2 camera's that store 2MB
> pictures using ARM.  The camera's are setup to take pictures at the same
> time, but when I do that it fails with the following message : "ohci1394:
> fw-host0: Waking dma ctx=0 ... processing is probably too slow", It works
> fine with only 1 camera connected, is this a problem with not having
> enough horsepower?  I thought maybe it could be that I was doing too much
> processing in the arm_callback, but I commented it all out, and it still
> fails.  I am using the vanilla 2.6.11 ieee1394 stuff.
> Thanks,
> Brian
>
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
>
>





