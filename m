In-Reply-To: <45F4457D.6050602@s5r6.in-berlin.de>
References: <45F3F5F9.9060402@s5r6.in-berlin.de>	<59ad55d30703111027i6ffafd5fw5d7f0038338395f1@mail.gmail.com>
	<202D3C10-0D90-4D85-AFC1-1635385E10B7@xant.net>
	<45F43FB2.4050304@joow.be> <45F4457D.6050602@s5r6.in-berlin.de>
Mime-Version: 1.0 (Apple Message framework v752.3)
Message-Id: <14E69756-0775-4E44-8F1A-8B5D4F1CBA0D@xant.net>
From: Andrea Guzzo <xant@xant.net>
Subject: Re: Submit liSight driver for mainline? (iSight audio ALSA driver)
Date: Sun, 11 Mar 2007 19:33:58 +0100
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>


On Mar 11, 2007, at 7:07 PM, Stefan Richter wrote:

> Pieter Palmers wrote:
> [...]
>> There is a possibility to have an ALSA userspace 'plugin' that
>> represents a harware device. I know it is used for the bluetooth  
>> audio
>> interfaces.
>>
>> I've tried implementing such a plugin for freebob, but I didn't  
>> find it
>> very easy, and so it ended up at the bottom of the 'todo' shelf.  
>> The API
>> seems to be a work in progress.
>>
>> I would ask on the alsa-devel mailing list.
>
> Andrea, it would be nice if you could ask there before we start  
> working
> on a submission.
>
> If the respective ALSA API is still not finalized, it would also be  
> good
> to hear either an estimate when it will be or if there is no  
> timeframe.

I'will ask asap on the alsa-devel mailing list about a way to  
implement an userspace audio driver.

While working on lisight I noticed that for usb audio devices they  
made a kernel space generic usbaudio driver
and, if I'm right, they exports a userspace api to register usb audio  
devices.
We could do something similar in the ieee1394 framework ...
this would be an approach similar to what have been done with raw1394  
and video1394 ... If I understood how it works there are two kernel  
modules
exporting a generic api to userspace ... used for example by  
libraw1394 and libvideo1394 .
Our audio1394 kernel module would communicate with userspace and  
attach userspace drivers , handling alsa device registration and,in  
general,
acting as a bridge to alsa kernel functionalites.

I go further asking for userspace support on the alsa-devel mailing  
list. As soon as I receive a reply , I'll forward it to you so we can  
decide
how to proceed.

Ciao,
Andrea.



