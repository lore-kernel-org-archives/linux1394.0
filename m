Message-ID: <27dd34e60807181222g731a525ei94ad0bd086956002@mail.gmail.com>
Date: Fri, 18 Jul 2008 12:22:35 -0700
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: libraw1394 2.0.0
In-Reply-To: <1216407778.18310.20.camel@dmoore.corp.google.com>
MIME-Version: 1.0
References: <27dd34e60807180227p447d8231y54d1f5274a502659@mail.gmail.com>
	<48807E46.5070609@s5r6.in-berlin.de>
	<1216389601.31402.43.camel@sxpert.obs.ujf-grenoble.fr>
	<27dd34e60807181058v3a0315aalb1a7cac5347ded87@mail.gmail.com>
	<1216405346.18310.3.camel@dmoore.corp.google.com>
	<27dd34e60807181136v79a5af92g1374819fdfe42701@mail.gmail.com>
	<1216407778.18310.20.camel@dmoore.corp.google.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@mit.edu>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Linux_1394 <linux1394-user@lists.sourceforge.net>

On Fri, Jul 18, 2008 at 12:02 PM, David Moore <dcm@mit.edu> wrote:
> On Fri, 2008-07-18 at 11:36 -0700, Dan Dennedy wrote:
>
>> This was on my locally installed libraw1394 2.0.0 pre-release - before
>> I had changed the libtool version to affect the version in the soname.
>
> Okay, fair enough.  I just want to make sure that the breakage you saw
> should only happen on your machine and not stock ubuntu, right?  Your

correct

> original email implied that this problem would break gstreamer-ffmpeg
> completely for others -- was I just misinterpreting?

I expressed myself poorly. I was thinking about build-time interface
version incompatibility, but I made it sound like it would manifest as
runtime breakage like in my case. If something had to be sacrificed,
more than likely it would have been the libraw1394 upgrade.

>> > (Of course, it's still a good idea for ffmpeg to migrate to the new
>> > libdc1394)
>>
>> Yep, and they will not do it themselves; dc1394 is way too peripheral for them.
>>
>
> It looks like ffmpeg upstream has already been patched for libdc1394
> 2.x:
> http://svn.mplayerhq.hu/ffmpeg/trunk/libavdevice/libdc1394.c?view=log

Great, and it's about 6 months old, which means many distros will
already have it! Sadly, Ubuntu Hardy's ffmpeg is over a year old, but
Intrepid's is svn20080206. I am always glad when a distro has a
compelling reason to upgrade ffmpeg.

-- 
+-DRD-+



