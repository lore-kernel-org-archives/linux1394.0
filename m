Subject: Re: Iso Bandwidth Management and Exterally Triggered Cameras
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3FAE6DAC.3040700@wldelft.nl>
References: <3FAD22F8.9080102@wldelft.nl>
	 <1068353224.18076.101.camel@kino.dennedy.org> <3FAE6DAC.3040700@wldelft.nl>
Message-Id: <1068420318.18076.120.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov  9 15:26:03 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Irv Elshoff <Irv.Elshoff@wldelft.nl>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Sun, 2003-11-09 at 11:39, Irv Elshoff wrote:

> > AFAIK, the Linux1394 drivers, libraw1394, and libdc1394 are NOT
> > allocating any bandwidth.
> I think you're wrong.  See below.

As one of the developers, I can assure you that you are wrong. None of
the Linux 1394 drivers, libraw1394, or libdc1394 is allocating
bandwidth.

> > > The IRM gets a 
> > > greater bandwidth claim ... than strictly required ...
> > >     
> > How are you observing this?
> I can only run three cameras at 400 Mb/s and one at 200 Mb/s.

Not a very meaningful observation.

> Since the cameras don't allocate bandwidth, the only other possibility
> is the "application software", i.e., my program, libraries and/or the
> kernel drivers.  In fact, I've seen bandwidth stuff in the driver
> source (2.4.22). 

Yes, because linux1394 is an IRM, so it has code to handle transactions
on these registers. However, it does not do any allocation automatically
when isochronous activity is started.

> I've also seen a table-based translation of format, mode and frame
> rate into "quadlets per packet", which appears to be translated

Yes, in libdc1394.

>  somewhere else into the bandwidth allocation units (time slices of
> about 20 nanoseconds) used by the IRM.

No, this does not exist.

I have only implemented bandwidth allocation in one Linux 1394
app--dv1394d--and then I disabled it (still allocating channel with
IRM). Some of my DV/Analog converters/cameras were allocating bandwidth
even though they were not actively transmitting or not releasing
bandwidth properly or something, which was causing me problems because
bandwidth runs out quickly. 

What application that uses libdc1394 are you using? Maybe it is the
culprit.





