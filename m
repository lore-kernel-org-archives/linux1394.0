Message-ID: <59ad55d30703111027i6ffafd5fw5d7f0038338395f1@mail.gmail.com>
Date: Sun, 11 Mar 2007 12:27:12 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: Submit liSight driver for mainline? (iSight audio ALSA driver)
In-Reply-To: <45F3F5F9.9060402@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <45F3F5F9.9060402@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Andrea Guzzo <xant@xant.net>, linux1394-devel@lists.sourceforge.net

On 3/11/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
...
> Also, do you know to what extent iSight's audio subunit is different
> from AV/C audio units?

It's its own thing.  It has a little register bank for controlling
gain and similar, and the streaming format is proprietary too.  It's
all documented on apples developer pages:

http://developer.apple.com/documentation/Hardware/Conceptual/iSightProgGuide/index.html

AV/C audio units use the IEC61883 streaming and synchronization
protocol and use AV/C commands and IEC61883 plugs to set up the
streaming.

> If you agree to a submission, please say if your contact should appear
> in the MAINTAINERS file in the root directory of Linux' sources.
>
> Speaking of a potential replacement of mainline's IEEE 1394 subsystem by
> Kristian's Juju stack --- I wouldn't make such a replacement directly
> dependent on a previous port of liSight to Juju, even if liSight made it
> into Linus' tree before Kristian's drivers.  This is unlike eth1394
> which I'd like to port/ to have ported before such a switch.  But as I
> said, a submission of liSight will increase its chance to get ported
> sooner than later.  (Note, I will not be the one to make any of such
> decisions, but my vote will probably weigh something in these matters.)

My take on this is that I'd rather see the iSight audio driver all in
user space, just as the libdc1394 and libiec61883 libraries handle
streaming entirely in userspace.  Either as a plugin to something like
pulseaudio or using an alsa loopback device (like the v4l loopback
device coriander uses).

cheers,
Kristian



