From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: 2.6.0-test7 nforce2 ipod problem
Message-ID: <NDBBLGIKBJENLAMOLFHGGENFDJAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <200310281433.24145.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 28 07:06:11 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew de Quincey <adq_dvb@lidskialf.net>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

>
> I'd like to determine whether this is an ipod or an nforce2
> ieee1394 issue.

Certainly

>
> As I don't have any other ieee1394 devices, can I just plug two
> ieee1394 PCs
> together using a standard firewire cable?

You can, but if they communicate it will be a different protocol. Talking to
a disk drive uses SBP2. Talking between PCs uses tcp/ip over 1394. (Unless
we have an app that allows a Linux box to become and SBP2 target, and even
then you are talking about something pretty different than your iPod.

>
> > > Hi, dunno if this is any help. Its definitely using the
> current nforce2
> > > workaround in the code; I turned on full debugging and got
> the  "Detected
> > > bus-reset loop. Forced a bus reset!" message. So as you say,
> sounds like
> > > there is another issue.

More in a moment...

> > Or there is no work around required at all. It's possibly just a
> > long-standing oversight in the Linux driver that's never been
> worked out.
>
> I now have the ieee1394a spec and the OHCI1394 specs, so I can
> hopefully help
> out identifying anything like this.

This is my opinion only. I think that there has been a long standing problem
with the Linux stack since 1999 when Andreas started this work that seems to
result in messages like (paraphrasing from memory) "Unsolicited response
packet received outside of *something I don't remember*". (Sorry for such
bad memory!) These messages always, in my case, come immediately after bus
resets have been received, and appear to have something to do (in my feeble
mind) with the Linux 1394 stack not properly handling the transaction label
stack in a couple of corner cases after bus reset. OHCI has some mechanisms
built in to do some of this, but it's a bit tricky. (Or so I'm told.)

I'm not a programmer, so I'm not much help. I started digging through the
code 18 months ago and ended up with many questions about corner conditions.
Really tracing all the things the stack does to do a single transaction is
quite convoluted. I asked some questions here and didn't get any responses,
so I just dropped it. To the best of my knowledge these problems, if they
ever existed, are probably still there waiting for some energetic person to
go find them. (You?) ;-)

I'm a hardware guy with a lot of background in 1394 (many 1394 IP blocks
sold to customers and 3 1394 chips, plus I worked on the 1394a spec in
committee) so I can help a lot in the area of a 1394 newbie wanting to
learn, but I no longer have any time to dig through the code. Too much real
work to do.

Count on me to answer questions, on-line or off.

Best of luck,
Mark





