Subject: Re: libraw1394 2.0.0
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <27dd34e60807181058v3a0315aalb1a7cac5347ded87@mail.gmail.com>
References: <27dd34e60807180227p447d8231y54d1f5274a502659@mail.gmail.com>
	<48807E46.5070609@s5r6.in-berlin.de>
	<1216389601.31402.43.camel@sxpert.obs.ujf-grenoble.fr>
	<27dd34e60807181058v3a0315aalb1a7cac5347ded87@mail.gmail.com>
Date: Fri, 18 Jul 2008 11:22:26 -0700
Message-Id: <1216405346.18310.3.camel@dmoore.corp.google.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Linux_1394 <linux1394-user@lists.sourceforge.net>

On Fri, 2008-07-18 at 10:58 -0700, Dan Dennedy wrote:
> I just noticed this on my Ubuntu 8.04 system:
> 
> (gst-inspect-0.10:8301): GStreamer-WARNING **: Failed to load plugin
> '/usr/lib/gstreamer-0.10/libgstffmpeg.so':
> /usr/lib/libdc1394_control.so.13: undefined symbol:
> raw1394_set_iso_handler
> 
> FFmpeg's dc1394 device support might be based on an older version of
> libdc1394 that still uses the deprecated iso functions that were
> dropped in this release of libraw1394. At first glance, this seems
> like a minor problem... except when it completely breaks the highly
> useful gstreamer-ffmpeg element. (sigh)
> 

I'm surprised the dpkg dependencies didn't take care of this.  Doesn't
the old version of libdc1394 you have installed depend on the old
version of libraw1394, so you have both old and new libraw1394 installed
at the same time to satisfy this dependency?

If the sonames are properly set on libraw1394 I don't think this should
be a problem.

(Of course, it's still a good idea for ffmpeg to migrate to the new
libdc1394)

-David




