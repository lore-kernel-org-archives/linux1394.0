From: Andrew de Quincey <adq_dvb@lidskialf.net>
Subject: Re: 2.6.0-test7 nforce2 ipod problem
References: <NDBBLGIKBJENLAMOLFHGGENFDJAB.mknecht@controlnet.com>
In-Reply-To: <NDBBLGIKBJENLAMOLFHGGENFDJAB.mknecht@controlnet.com>
MIME-Version: 1.0
Message-Id: <200310281523.49880.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 28 07:28:17 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

> You can, but if they communicate it will be a different protocol. Talking
> to a disk drive uses SBP2. Talking between PCs uses tcp/ip over 1394.
> (Unless we have an app that allows a Linux box to become and SBP2 target,
> and even then you are talking about something pretty different than your
> iPod.

Nah, I just want to see if they can see each other on the bus... I don't need 
it to actually send anything beyond that.


> This is my opinion only. I think that there has been a long standing
> problem with the Linux stack since 1999 when Andreas started this work that
> seems to result in messages like (paraphrasing from memory) "Unsolicited
> response packet received outside of *something I don't remember*". (Sorry
> for such bad memory!) These messages always, in my case, come immediately
> after bus resets have been received, and appear to have something to do (in
> my feeble mind) with the Linux 1394 stack not properly handling the
> transaction label stack in a couple of corner cases after bus reset. OHCI
> has some mechanisms built in to do some of this, but it's a bit tricky. (Or
> so I'm told.)
>
> I'm not a programmer, so I'm not much help. I started digging through the
> code 18 months ago and ended up with many questions about corner
> conditions. Really tracing all the things the stack does to do a single
> transaction is quite convoluted. I asked some questions here and didn't get
> any responses, so I just dropped it. To the best of my knowledge these
> problems, if they ever existed, are probably still there waiting for some
> energetic person to go find them. (You?) ;-)

Hmm, this seems to be what I always end up doing with linux. I'll have a go, 
but can't guarantee I won't lose interest. 

As you said, your hard disks seem to have the same problems I have; unreliable 
detection... I assume there aren't any useful logs generated?

> I'm a hardware guy with a lot of background in 1394 (many 1394 IP blocks
> sold to customers and 3 1394 chips, plus I worked on the 1394a spec in
> committee) so I can help a lot in the area of a 1394 newbie wanting to
> learn, but I no longer have any time to dig through the code. Too much real
> work to do.

What other specs should I be on the lookout for? 

I got the IEEE1394a (draft) & the SBP2 specs from the t10.org site (an old 
favourite that).




