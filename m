From: Matthias =?utf-8?q?H=C3=A4nel?= <matthias@php-site.de>
Subject: Re: IEEE1394: Video1394 and ohci driver
References: <s2b2dc71.046@EMAIL>
In-Reply-To: <s2b2dc71.046@EMAIL>
MIME-Version: 1.0
Message-Id: <200506171735.24598.matthias@php-site.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 17 08:32:57 2005
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

Am Freitag, 17. Juni 2005 10:51 schrieb Prashant M Alange:
> Hi,One of my project includes providing ieee1394 support for embedded
> product.This 1394 subsytem would be used for video application to capture
> images from firewire devices.This involves  TI TSB12LV32IPZ controller and
> TSB41AB3IPSP PHY. I got the patch for gpl2lynx driver and config-rom
> version from linux1394 site. I am hoping that this gp2lynx driver would
> work directly without any problem but I have following doubts..
> 1) Has 
> anyone used this gp2lynx driver and experienced any problem?     
I doubt it will work out of the box. I compiled the driver for ARM with 
Raw1394 and it didn't work on my first aproach. Actually, I hadn't enough 
time to do some research on that problem but I think it cann't be too hard.
Actually, the pcilynx-driver (witch is probably the base of the gp2lynx 
driver) doesn't work in all cases for async transfer too.

> Most
> probably it would be ARM processor. 2) My idea of implementing this is to
> use        video1394.o        ieee1394.o        gpl2lynx.o     above
> drivers and an application that communicates to video1394 driver to capture
> the data from firewire device.   But I came across a FAQ on that says
> video1394 driver works only with ohci driver. I do not understand the
> relation between the video1394     and ohci driver. My understanding is the
> video driver would use the functionalities offered by ieee1394 driver and
> so video driver is isolated    from the hardware driver.    
Actually, it should be like that but in some parts of the video1394 driver it 
seems to be hard wired to ohci. Why don't you use raw1394 instead? The user 
space iidc implementation isn't that hard, see coriander and libdc1394.

> Can anybody 
> tell me as to why this driver is dependent on ohci driver? If so then how
> can I achieve my purpose of video application with     gpl2lynx driver? 3)
> How to test this iee1394 subsytem on embedded product during development?
That is probably the best question. Testing is a big issue espacially in 
embeded systems. I prefer a telnetd based session to observe all the kernel 
debug messages.

> Since I am new to ieee1394, it would be very helpful for me to go ahead if
> you can shed some light on this. Thanks in advance.Prashant
It will be pretty hard to use a new technology in a new embeded system.
You could do some of your first implementation in "normal" Linux on a x86 
system and then port it to your ARM plattform. You will probably need a 
firewire ananlyser to see what is going on on the bus. These are pretty 
expensive you could use nosy instead. It's a software based firewire 
"sniffer" that works only on PCILynx cards ;)

best regards
Matthias



