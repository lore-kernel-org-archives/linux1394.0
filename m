Subject: DV over ieee1394, v4l and arts/oss
From: Richard Baverstock <rbaverst@engmail.uwaterloo.ca>
Message-Id: <1100986719.7817.10.camel@rn-v1w5c05.uwaterloo.ca>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 20 13:44:00 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I've just been talking with some colleagues of mine on IRC, who had an
idea regarding how video and audio is transferred to cameras over
ieee1394. Has it been considered to have a video device that is
connected via firewire/ieee1934 to "appear" as though it's a v4l2 device
and a seperate audio device (instead or in addition to the one
(/dev/dv1394) that currently exists)? We're thinking something along the
lines of how USB audio devices, when plugged in, become alsa/oss devices
or appear to be alsa devices.


Richard Baverstock




