From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.6.0-test7 nforce2 ipod problem
Message-ID: <20031028151602.GD7904@phunnypharm.org>
References: <200310281433.24145.adq_dvb@lidskialf.net> <NDBBLGIKBJENLAMOLFHGGENFDJAB.mknecht@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <NDBBLGIKBJENLAMOLFHGGENFDJAB.mknecht@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 28 07:35:11 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Andrew de Quincey <adq_dvb@lidskialf.net>, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

> >
> > As I don't have any other ieee1394 devices, can I just plug two
> > ieee1394 PCs
> > together using a standard firewire cable?
> 
> You can, but if they communicate it will be a different protocol. Talking to
> a disk drive uses SBP2. Talking between PCs uses tcp/ip over 1394. (Unless
> we have an app that allows a Linux box to become and SBP2 target, and even
> then you are talking about something pretty different than your iPod.

Since his problem is entirely the fact that the 1394bus does not even
report that the device is there (not even a selfid), connecting the PC's
will give some additional info. At that level they are speaking the
exact same protocol (1394 bus level stuff).

> >
> > > > Hi, dunno if this is any help. Its definitely using the
> > current nforce2
> > > > workaround in the code; I turned on full debugging and got
> > the  "Detected
> > > > bus-reset loop. Forced a bus reset!" message. So as you say,
> > sounds like
> > > > there is another issue.
> 
> More in a moment...
> 
> > > Or there is no work around required at all. It's possibly just a
> > > long-standing oversight in the Linux driver that's never been
> > worked out.
> >
> > I now have the ieee1394a spec and the OHCI1394 specs, so I can
> > hopefully help
> > out identifying anything like this.
> 
> This is my opinion only. I think that there has been a long standing problem
> with the Linux stack since 1999 when Andreas started this work that seems to
> result in messages like (paraphrasing from memory) "Unsolicited response
> packet received outside of *something I don't remember*". (Sorry for such
> bad memory!) These messages always, in my case, come immediately after bus
> resets have been received, and appear to have something to do (in my feeble
> mind) with the Linux 1394 stack not properly handling the transaction label
> stack in a couple of corner cases after bus reset. OHCI has some mechanisms
> built in to do some of this, but it's a bit tricky. (Or so I'm told.)

You know, that's been gone a long while. That problem was a race
conditition in the code that waited for a packet to timeout. It was a
really long standing bug, enhanced by several other new bits of code,
and worsened by increasingly faster machines over time, not to mention
more agressive scheduling in the kernel. Check revision 1014 in the
repo.

If you are still seeing this problem with latest code, let me know.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



