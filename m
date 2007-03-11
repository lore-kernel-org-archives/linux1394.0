In-Reply-To: <59ad55d30703111027i6ffafd5fw5d7f0038338395f1@mail.gmail.com>
References: <45F3F5F9.9060402@s5r6.in-berlin.de>
	<59ad55d30703111027i6ffafd5fw5d7f0038338395f1@mail.gmail.com>
Mime-Version: 1.0 (Apple Message framework v752.3)
Message-Id: <202D3C10-0D90-4D85-AFC1-1635385E10B7@xant.net>
From: Andrea Guzzo <xant@xant.net>
Subject: Re: Submit liSight driver for mainline? (iSight audio ALSA driver)
Date: Sun, 11 Mar 2007 18:34:12 +0100
Content-Type: text/plain; charset="ISO-8859-1"; delsp=yes; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q? Kristian_H=F8gsberg ?= <krh@bitplanet.net>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net


On Mar 11, 2007, at 6:27 PM, Kristian H=F8gsberg wrote:


>
> My take on this is that I'd rather see the iSight audio driver all in
> user space, just as the libdc1394 and libiec61883 libraries handle
> streaming entirely in userspace.  Either as a plugin to something like
> pulseaudio or using an alsa loopback device (like the v4l loopback
> device coriander uses).
>
Initially I wanted to do an userspace driver too ...
my problem was how to register an audio device from userspace...
I think an alsa driver needs to be a kernel space driver....am I=20=20
wrong? ...
is there a way to register an audio device from userspace?
alsa loopback device?


ciao,
Andrea.




