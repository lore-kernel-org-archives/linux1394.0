From: Andrew Hogue <hogue@cs.yorku.ca>
Subject: Re: Camera Synchronization 
Message-ID: <Pine.LNX.4.50.0301181719310.6860-100000@nemesis.cs.yorku.ca>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 18 14:21:01 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi again,

> I don't recall the Fire-i 400's having a trigger input. I have several of
> them, and that is a serious drawback to them in my application.

Yeah, there is no external port for a synch cable....

> The Dragonfly cameras from (don't remember) claim to be able to
> synchronize to each other, and there is allegedly a bus-connector that
> allows Dragonflys on different ports to synchronize. B/W and Bayer output
> only make them unusable for me.

Yeah, I've seen the Dragonfly camera from PointGrey (www.ptgrey.com).
At some point I might just give up on the unibrains and buy a bunch of
these.

> P.S. The Fire-i 400's have an absolutely abysmal de-Bayering algorithm
> that results in bad jaggies on every nearly horizontal edge,

But only on some of them!  I have 8 of these cameras and only 2 of them
have the bad jaggies.  I sent one of them back and received another camera
which was fine.  Strange.

One thing I did notice about them is that when you daisy-chain them
together, some cameras will introduce "noise" into the image.  Strange for
a digital signal isn't it?

> So, I suggest Sony cameras. More resolution, better support, trigger mode
> is supported, but higher price. You get what you pay for.

I totally agree.

Have you seen or used the Cohu 7800 series camera?
http://www.cohu-cameras.com/products/7800.htm
It sounds interesting since it can provide 640x480 at 120fps and 1280x1024
at 30fps (and has an external trigger).  The only issue is the
non-firewire interface.  They use a CameraLink interface, but they do say
that there is a linux driver for it... so who knows.

Thanks for the information.

-- Andrew



