Message-ID: <27dd34e60807181058v3a0315aalb1a7cac5347ded87@mail.gmail.com>
Date: Fri, 18 Jul 2008 10:58:51 -0700
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: libraw1394 2.0.0
In-Reply-To: <1216389601.31402.43.camel@sxpert.obs.ujf-grenoble.fr>
MIME-Version: 1.0
References: <27dd34e60807180227p447d8231y54d1f5274a502659@mail.gmail.com>
	<48807E46.5070609@s5r6.in-berlin.de>
	<1216389601.31402.43.camel@sxpert.obs.ujf-grenoble.fr>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Rapha=EBl_Jacquot?= <sxpert@sxpert.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Linux_1394 <linux1394-user@lists.sourceforge.net>

On Fri, Jul 18, 2008 at 7:00 AM, Rapha=EBl Jacquot <sxpert@sxpert.org> wrot=
e:
> On Fri, 2008-07-18 at 13:28 +0200, Stefan Richter wrote:
>> Dan Dennedy wrote:
>> > I released the new libraw1394 2.0.0 that supports both ieee1394 and
>> > firewire. The tarball is on the linux1394.org homepage.
>>
>> Dan, thanks a lot for making this happen.
>>
>> Apologies to everybody who got into trouble due to the interface
>> breakage by the new drivers since they went into mainline.  I am to
>> blame for this because I didn't inform myself enough at the time when
>> mainline merge was suggested and didn't become active to push the juju
>> backend for libraw1394 upstream.  I'm very sorry, this went really badly.
>
> time to get this thing in debian "usable" asap...
> wanna be able to use my camcorder again ;)

I just noticed this on my Ubuntu 8.04 system:

(gst-inspect-0.10:8301): GStreamer-WARNING **: Failed to load plugin
'/usr/lib/gstreamer-0.10/libgstffmpeg.so':
/usr/lib/libdc1394_control.so.13: undefined symbol:
raw1394_set_iso_handler

FFmpeg's dc1394 device support might be based on an older version of
libdc1394 that still uses the deprecated iso functions that were
dropped in this release of libraw1394. At first glance, this seems
like a minor problem... except when it completely breaks the highly
useful gstreamer-ffmpeg element. (sigh)

Someone from the libdc1394 camp might want to look into this and send
a patch to FFmpeg if necessary.

--=20
+-DRD-+



