Subject: Re: Iso Bandwidth Management and Exterally Triggered Cameras
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3FAE70D0.1060908@wldelft.nl>
References: <3FAD22F8.9080102@wldelft.nl>
	 <1068353224.18076.101.camel@kino.dennedy.org> <3FAE6DAC.3040700@wldelft.nl>
	 <3FAE70D0.1060908@wldelft.nl>
Message-Id: <1068420627.18183.122.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov  9 15:31:08 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Irv Elshoff <Irv.Elshoff@wldelft.nl>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Sun, 2003-11-09 at 11:52, Irv Elshoff wrote:
> Irv Elshoff wrote:
> > > AFAIK, the Linux1394 drivers, libraw1394, and libdc1394 are NOT
> > > allocating any bandwidth.
> > I think you're wrong.  See below.
> Whoops, you're right.  I misread "allocating" for "requesting".  The
> IRM always does the actual allocation; the Linux drivers and libs do
> the requesting.  Sorry for any confusion.

I was not being picky about semantics. I understood what you meant, but
I know nothing in the linux1394, libraw1394, or libdc1394 code is
automatically requesting bandwidth.





