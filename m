From: "Kurt Konolige" <konolige@AI.SRI.COM>
Subject: RE: rawiso update & documentation
Message-ID: <006601c27ee9$68a24560$2b416b82@ai.sri.com>
MIME-Version: 1.0
In-Reply-To: <20021028202015.A22233@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 17:28:03 2002
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>, Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

I get the Dans confused...

Anyhow, thanks to Dan D for a cogent explanation of the video apps and their
need for buffer-per-frame.

Dan M, you might take a look at video1394 to see how it handles setting up
the chaining DMA program to fill a buffer-per-frame using the sync bit.

Also, while theoretically copying from cached data can be cheap, in actual
practice many things can interfere.  A typical vision app will access the
data many times, but it may concentrate on certain parts of the image, or
use other data that flushes image data from the cache.  In my own
experience, handling IEC-type formats where I have to look at every packet,
the app can require 50% more CPU time than a buffer-per-frame scheme.

Cheers --Kurt

> -----Original Message-----
> From: Dan Maas [mailto:dmaas@maasdigital.com]
> Sent: Monday, October 28, 2002 5:20 PM
> To: Dan Dennedy
> Cc: Kurt Konolige; linux1394-devel
> Subject: Re: rawiso update & documentation
>
>
> * Dan Dennedy (dan@dennedy.org) wrote:
> > Yes, that is exactly what is needed. Digital Camera uses the sync
> > field of iso packet header to indicate start-of-frame. This works
> > great in buffer fill mode because there are no empty packets. The
> > rate is adjusted by varying the packet size depending upon the
> > format/resolution of the video. So, you can program exactly the
> > number of descriptor blocks needed to fill a single buffer, but you
> > then need to tell DMA to to wait for that sync field (the w field of
> > INPUT_MORE).
>
> I see. I think rawiso could handle this. It would have to be a
> separate API though, since today's code requires a non-contiguous
> packet buffer.
>
> I can see that we might end up with two APIs - a "streaming" API
> suitable for IEC 61883 stuff, and a "batch" API for this digital
> camera stuff...
>
> > the iso header for applications to check for the sync tag. However,
> > many in this field need the lowest latency possible. Therefore, the
> > mmap feature of video1394 has been very critical in conjunction with
> > its ability to indicate the number of ready buffers (frames). Using
> > this, an application (libdc1394) is able to skip the intermediate
> > ready frames, and deliver just the latest one. (libdc1394 has
> > another mode that allows an application to receive every frame if
> > that is more desirable for the application.) I am not sure if we can
> > achieve the same level of low latency using the new rawiso API.
>
> I see. This is a fundamentally different approach from the current
> rawiso code. My focus has been "zero dropped packets at any cost,"
> whereas this seems to be "just give me the latest frame."
>
> I will have to think about this some more. I'm pretty sure this is
> going to require a separate API at both the kernel hpsb level and
> the libraw1394 user level.
>
> > I think you would be blown away by the applications! People use it
> > for stereo imaging, digital microscopy, robotics, machine vision,
> > etc. In any case, I don't know the details of the low latency
> > applications.
>
> My point was that you are doing *something* with the data. Even if you
> are simply scanning the data without recording it, everything *will*
> end up in the CPU cache. And once the data is cached, performing an
> extra copy or two is very cheap.
>
> The biggest benefit of "zero copy" only applies when the CPU never
> touches the data at all. e.g. sending data directly from kernel
> filesystem buffesr with sendfile()
>
> > Unfortunately, I can not keep up to spot these issues! But it's
> > definitely not too late.
>
> My current focus is just getting the streaming rawiso work into
> ieee1394 and libraw1394 trunk for DV/MPEG-2/AMDTP... We can worry
> about other uses later...
>
> I'll be out of town Wednesday on business. I'm hoping to get the
> kernel side of rawiso merged before I leave. libraw1394 will have to
> wait until I get back later this week.
>
> Regards,
> Dan




