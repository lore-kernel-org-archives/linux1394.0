From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: 2.6.0-test7 nforce2 ipod problem
Message-ID: <NDBBLGIKBJENLAMOLFHGKEKIDJAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <200310271002.55567.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 27 06:58:31 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew de Quincey <adq_dvb@lidskialf.net>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

> > Reread his last email. He says that none of the kernels work, unless he
> > boots his machine in a particular way in which the iPod recognizes the
> > connection, and then any kernel versions works. The only difference is
> > under XP, this doesn't have to happen, which leads me to believe there
> > is a work around.

I would agree. Probably there is a work around. Like you Andrew, I've
reported similar problems for the last 18 months with certain Western
Digital disk drives. They work perfectly under Windows. They barely work
under Linux. They generally aren't recognized at boot time. Sometimes
specific patterns of power off/on and cable pulls will get the system to
recognize them. It's independent of what OHCI controller I'm using or what
PC I'm hooking them up to.

Unfortunately the developers don't have these specific drives, so they
cannot debug it and the problems persist 18 months later.

I think that your iPod will get more attention. It will likely get worked
out.

>
> Hi, dunno if this is any help. Its definitely using the current nforce2
> workaround in the code; I turned on full debugging and got the  "Detected
> bus-reset loop. Forced a bus reset!" message. So as you say, sounds like
> there is another issue.
>
> Incidentally, theres no sign of an nforce2-specific firewire driver; any
> workaround has to be in MS's standard ieee1394 drivers.
>

Or there is no work around required at all. It's possibly just a
long-standing oversight in the Linux driver that's never been worked out.

Good luck,
Mark





