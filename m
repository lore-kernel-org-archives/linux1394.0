Message-ID: <45F4457D.6050602@s5r6.in-berlin.de>
Date: Sun, 11 Mar 2007 19:07:57 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Submit liSight driver for mainline? (iSight audio ALSA driver)
References: <45F3F5F9.9060402@s5r6.in-berlin.de>	<59ad55d30703111027i6ffafd5fw5d7f0038338395f1@mail.gmail.com>
	<202D3C10-0D90-4D85-AFC1-1635385E10B7@xant.net>
	<45F43FB2.4050304@joow.be>
In-Reply-To: <45F43FB2.4050304@joow.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Andrea Guzzo <xant@xant.net>, =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, Pieter Palmers <pieterp@joow.be>

Pieter Palmers wrote:
> Andrea Guzzo wrote:
>> On Mar 11, 2007, at 6:27 PM, Kristian Høgsberg wrote:
>>> My take on this is that I'd rather see the iSight audio driver all in
>>> user space, just as the libdc1394 and libiec61883 libraries handle
>>> streaming entirely in userspace.  Either as a plugin to something like
>>> pulseaudio or using an alsa loopback device (like the v4l loopback
>>> device coriander uses).

Yes, if it doesn't limit functionality and doesn't require a _very_ huge
code overhead, a userspace driver would be preferable.  However I don't
know how that would work out for something like liSight.

>> Initially I wanted to do an userspace driver too ...
>> my problem was how to register an audio device from userspace...
[...]
> There is a possibility to have an ALSA userspace 'plugin' that
> represents a harware device. I know it is used for the bluetooth audio
> interfaces.
> 
> I've tried implementing such a plugin for freebob, but I didn't find it
> very easy, and so it ended up at the bottom of the 'todo' shelf. The API
> seems to be a work in progress.
> 
> I would ask on the alsa-devel mailing list.

Andrea, it would be nice if you could ask there before we start working
on a submission.

If the respective ALSA API is still not finalized, it would also be good
to hear either an estimate when it will be or if there is no timeframe.
-- 
Stefan Richter
-=====-=-=== --== -=-==
http://arcgraph.de/sr/



