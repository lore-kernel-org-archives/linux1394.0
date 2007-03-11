Message-ID: <45F43FB2.4050304@joow.be>
Date: Sun, 11 Mar 2007 18:43:14 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: Submit liSight driver for mainline? (iSight audio ALSA driver)
References: <45F3F5F9.9060402@s5r6.in-berlin.de>	<59ad55d30703111027i6ffafd5fw5d7f0038338395f1@mail.gmail.com>
	<202D3C10-0D90-4D85-AFC1-1635385E10B7@xant.net>
In-Reply-To: <202D3C10-0D90-4D85-AFC1-1635385E10B7@xant.net>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrea Guzzo <xant@xant.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Andrea Guzzo wrote:
> On Mar 11, 2007, at 6:27 PM, Kristian Høgsberg wrote:
> 
> 
>> My take on this is that I'd rather see the iSight audio driver all in
>> user space, just as the libdc1394 and libiec61883 libraries handle
>> streaming entirely in userspace.  Either as a plugin to something like
>> pulseaudio or using an alsa loopback device (like the v4l loopback
>> device coriander uses).
>>
> Initially I wanted to do an userspace driver too ...
> my problem was how to register an audio device from userspace...
> I think an alsa driver needs to be a kernel space driver....am I  
> wrong? ...
> is there a way to register an audio device from userspace?
> alsa loopback device?
There is a possibility to have an ALSA userspace 'plugin' that 
represents a harware device. I know it is used for the bluetooth audio 
interfaces.

I've tried implementing such a plugin for freebob, but I didn't find it 
very easy, and so it ended up at the bottom of the 'todo' shelf. The API 
seems to be a work in progress.

I would ask on the alsa-devel mailing list.

Pieter




