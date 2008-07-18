Subject: Re: libraw1394 2.0.0
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <27dd34e60807181136v79a5af92g1374819fdfe42701@mail.gmail.com>
References: <27dd34e60807180227p447d8231y54d1f5274a502659@mail.gmail.com>
	<48807E46.5070609@s5r6.in-berlin.de>
	<1216389601.31402.43.camel@sxpert.obs.ujf-grenoble.fr>
	<27dd34e60807181058v3a0315aalb1a7cac5347ded87@mail.gmail.com>
	<1216405346.18310.3.camel@dmoore.corp.google.com>
	<27dd34e60807181136v79a5af92g1374819fdfe42701@mail.gmail.com>
Date: Fri, 18 Jul 2008 12:02:58 -0700
Message-Id: <1216407778.18310.20.camel@dmoore.corp.google.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Linux_1394 <linux1394-user@lists.sourceforge.net>

On Fri, 2008-07-18 at 11:36 -0700, Dan Dennedy wrote:

> This was on my locally installed libraw1394 2.0.0 pre-release - before
> I had changed the libtool version to affect the version in the soname.

Okay, fair enough.  I just want to make sure that the breakage you saw
should only happen on your machine and not stock ubuntu, right?  Your
original email implied that this problem would break gstreamer-ffmpeg
completely for others -- was I just misinterpreting?

> > If the sonames are properly set on libraw1394 I don't think this should
> > be a problem.
> 
> You think packagers will maintain two versions of libraw1394? One that
> works with the new firewire subsystem they have enabled and one that
> does not?
> 

No, I wouldn't expect that.  I would just expect that as long as they
ship an old version of libdc1394, they would ship the old version of
libraw1394 that satisfies the linker.

> > (Of course, it's still a good idea for ffmpeg to migrate to the new
> > libdc1394)
> 
> Yep, and they will not do it themselves; dc1394 is way too peripheral for them.
> 

It looks like ffmpeg upstream has already been patched for libdc1394
2.x:
http://svn.mplayerhq.hu/ffmpeg/trunk/libavdevice/libdc1394.c?view=log


-David




