Subject: Re: DV over ieee1394, v4l and arts/oss
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1100986719.7817.10.camel@rn-v1w5c05.uwaterloo.ca>
References: <1100986719.7817.10.camel@rn-v1w5c05.uwaterloo.ca>
Message-Id: <1101171204.3481.33.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 22 16:58:02 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Richard Baverstock <rbaverst@engmail.uwaterloo.ca>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Sat, 2004-11-20 at 16:38 -0500, Richard Baverstock wrote:
> I've just been talking with some colleagues of mine on IRC, who had an
> idea regarding how video and audio is transferred to cameras over
> ieee1394. Has it been considered to have a video device that is
> connected via firewire/ieee1934 to "appear" as though it's a v4l2 device

It is possible when somebody programs it :-). v4l2 provides a stream
format field that includes an enum for DV. It is not forseeable to
provide uncompressed video unless using the vloopback device because
decoding in the kernel is a no-no. Personally, I do not think it is very
interesting because there are mulitmedia frameworks and uberlibs like
ffmpeg that already support DV over 1394. Even apps that disguise their
framework like Xine, VLC, and mplayer can read from DV on stdin.

> and a seperate audio device (instead or in addition to the one
> (/dev/dv1394) that currently exists)? We're thinking something along the
> lines of how USB audio devices, when plugged in, become alsa/oss devices
> or appear to be alsa devices.

It might make more sense for audio since that area on 1394 is less
mature and established. However, I would expect most folks using
1394-based audio devices are working on the professional level and
therefore using Jack. One could easily write a daemon that uses
libiec61883 or libraw1394 and supplies a jack connection. 

Counter arguments are welcome, and I am certainly not intending to
discourage anyone from coding with 1394 at the kernel level!





