Subject: Re: hang on everything past 2.4.20
From: Jonathan Wolfe <jwolfe@graphics.csail.mit.edu>
In-Reply-To: <20040301232426.GM1078@phunnypharm.org>
References: <1078176495.1943.6.camel@eclerk.csail.mit.edu>
	 <20040301221514.GJ1078@phunnypharm.org>
	 <1078182615.1644.17.camel@eclerk.csail.mit.edu>
	 <20040301232426.GM1078@phunnypharm.org>
Message-Id: <1078351274.1656.13.camel@eclerk.csail.mit.edu>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  3 14:16:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, 2004-03-01 at 18:24, Ben Collins wrote:
> On Mon, Mar 01, 2004 at 06:10:15PM -0500, Jonathan Wolfe wrote:
> > On Mon, 2004-03-01 at 17:15, Ben Collins wrote:
> > > On Mon, Mar 01, 2004 at 04:28:15PM -0500, Jonathan Wolfe wrote:
> > > > Hi all,
> > > > 
> > > > Has anyone experienced hanging with simple capture from a webcam (I've
> > > > tried iBot and the ADS Pyro) in versions past what is included in
> > > > 2.4.20?
> > > > 
> > > > I have tried simply running Coriander to view the video stream in order
> > > > to test new versions of the driver, but they all seem to hang the
> > > > machine.
> > > > 
> > > > I just tried 2.6.4-rc1 and I was able to receive from the camera but the
> > > > minute I tried to display also I get a solid hang.
> > > 
> > > I've heard this, but so far no one has been willing to go revision by
> > > revision through the linux-2.4 branch of our repo and nail down exactly
> > > which change caused the problem.
> > > 
> > > Are you willing?
> > 
> > Sure am, I'd love to nail this bug.  As far as I know, it happened
> > somewhere between 2.4.20 and 2.4.21 because (at least last time I
> > checked), 2.4.21 hangs pretty instantaneously.
> 
> We're going to need finer granularity than that. The diff for ieee1394
> between 2.4.20 and 2.4.21 is pretty big. So start with rev 587 of
> branches/linux-2.4 from the repo (see linux1394.org for how to access
> the repo), and then move up a rev and retry till it dies on you.
> 
> Thanks!

OK, I started with Rev. 686 because that was the beginning of the
linux-2.4 branch in the repo.  This worked fine.  I made it up through
r808 being able to run Coriander, view the video stream, switch modes
and frame rates just fine for what seems to me like a stable amount of
time (I say that because when I've experienced crashes they have been
within seconds or instantaneous).

r809 causes what looks to be the same hang that I've experienced, and it
happened when I tried to switch modes in Coriander (I'm running 0.99 and
using the raw1394 mode, by the way).

This rev was: "merge the rawiso implementation from trunk ohci1394.c". 
I'm poking through the code now to see what I can see, but I'm not
nearly as familiar with it as all of you are.  Any suggestions for where
to start are welcome.




