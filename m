Message-ID: <45F45A13.1090308@s5r6.in-berlin.de>
Date: Sun, 11 Mar 2007 20:35:47 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Submit liSight driver for mainline? (iSight audio ALSA driver)
References: <45F3F5F9.9060402@s5r6.in-berlin.de>	<59ad55d30703111027i6ffafd5fw5d7f0038338395f1@mail.gmail.com>	<202D3C10-0D90-4D85-AFC1-1635385E10B7@xant.net>	<45F43FB2.4050304@joow.be>
	<45F4457D.6050602@s5r6.in-berlin.de>
	<14E69756-0775-4E44-8F1A-8B5D4F1CBA0D@xant.net>
In-Reply-To: <14E69756-0775-4E44-8F1A-8B5D4F1CBA0D@xant.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrea Guzzo <xant@xant.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>

Andrea Guzzo wrote:
> I'will ask asap on the alsa-devel mailing list about a way to  
> implement an userspace audio driver.
> 
> While working on lisight I noticed that for usb audio devices they  
> made a kernel space generic usbaudio driver
> and, if I'm right, they exports a userspace api to register usb audio  
> devices.
> We could do something similar in the ieee1394 framework ...

OK... I'm not familiar with the goals and scope of this USB audio API
though to form a qualified opinion. :-)

> this would be an approach similar to what have been done with raw1394  
> and video1394 ... If I understood how it works there are two kernel  
> modules
> exporting a generic api to userspace ... used for example by  
> libraw1394 and libvideo1394 .

libdc1394 in case of video1394, although there are also application
developers who access video1394 directly.  raw1394's userspace ABI on
the other hand is only meant to be accessed via libraw1394, and that
allows us to change the kernel ABI to some degree.  Kristian's new and
quite comprehensive port of libraw1394 to his new ABI is a fine
demonstration of this.

> Our audio1394 kernel module would communicate with userspace and  
> attach userspace drivers , handling alsa device registration and,in  
> general,
> acting as a bridge to alsa kernel functionalites.

Sounds somehow like the audio related part of the userspace interface
should rather come from ALSA itself.  A hypothetical FireWire audio
library could provide an ALSA layer if this is something which FireWire
developers would like to share. That is, *if* ALSA has or will get a
suitable userspace interface.

> I go further asking for userspace support on the alsa-devel mailing  
> list. As soon as I receive a reply , I'll forward it to you so we can  
> decide how to proceed.

Thanks. You could also Cc me or even the list when you ask there.
-- 
Stefan Richter
-=====-=-=== --== -=-==
http://arcgraph.de/sr/



