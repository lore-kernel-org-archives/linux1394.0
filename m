Subject: Re: Image interleave with juju stack and 2 cameras
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <47BB0F99.3080101@control.lth.se>
References: <47BB0F99.3080101@control.lth.se>
Date: Tue, 19 Feb 2008 13:38:53 -0500
Message-Id: <1203446333.28871.8.camel@aries.csail.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Anders Blomdell <anders.blomdell@control.lth.se>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 2008-02-19 at 18:19 +0100, Anders Blomdell wrote:
> Resend of (almost identical) message sent to linux1394-user, please bear with me.
> 
> Anders Blomdell wrote:
> > When using the juju stack, linux-2.6.25-rc2 libdc1394-2.0.1, libraw1394-1.3.0
> > and 2 identical basler cameras, a program that essentially runs the loop below
> > (error handling and initializations omitted for clarity), data from the two
> > cameras gets mixed in the returned images, when running the old firewire stack
> > (same versions of libdc and libraw, but not configured --with-juju-dir), images
> > from the two cameras are separated. Does anybody have an idea of where to start
> > to fix this problem?

The main problem is that juju currently only supports a single iso
stream at a time.  I think the way it's implemented now, if you request
a second stream, it just hands you back the context for the first
stream.  I'm actually surprised it didn't cause your application to
crash when doing this.

The second problem is that iso channel allocation in libdc1394 for juju
is not implemented (all cameras currently get channel 0).  You can solve
this manually, by specifying channel 0 for your first camera and channel
1 for the second camera using dc1394_video_set_iso_channel().  But that
still won't solve the first problem.

The short answer is that if you want to use multiple cameras at once,
you should use the old stack.

If you want to help add the feature, take a look at line 681 of
drivers/firewire/fw-cdev.h in the function ioctl_create_iso_context().
I think it's just some book keeping that needs to be added.  The low
level OHCI support already can handle multiple streams.

Regards,

David




