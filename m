Message-ID: <45F457F2.1060405@joow.be>
Date: Sun, 11 Mar 2007 20:26:42 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: Submit liSight driver for mainline? (iSight audio ALSA driver)
References: <45F3F5F9.9060402@s5r6.in-berlin.de>	<59ad55d30703111027i6ffafd5fw5d7f0038338395f1@mail.gmail.com>
	<202D3C10-0D90-4D85-AFC1-1635385E10B7@xant.net>
	<45F43FB2.4050304@joow.be> <45F4457D.6050602@s5r6.in-berlin.de>
	<14E69756-0775-4E44-8F1A-8B5D4F1CBA0D@xant.net>
In-Reply-To: <14E69756-0775-4E44-8F1A-8B5D4F1CBA0D@xant.net>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrea Guzzo <xant@xant.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Andrea Guzzo wrote:
> 
> On Mar 11, 2007, at 7:07 PM, Stefan Richter wrote:
> 
>> Pieter Palmers wrote:
>> [...]
>>> There is a possibility to have an ALSA userspace 'plugin' that
>>> represents a harware device. I know it is used for the bluetooth audio
>>> interfaces.
>>>
>>> I've tried implementing such a plugin for freebob, but I didn't find it
>>> very easy, and so it ended up at the bottom of the 'todo' shelf. The API
>>> seems to be a work in progress.
>>>
>>> I would ask on the alsa-devel mailing list.
>>
>> Andrea, it would be nice if you could ask there before we start working
>> on a submission.
>>
>> If the respective ALSA API is still not finalized, it would also be good
>> to hear either an estimate when it will be or if there is no timeframe.
> 
> I'will ask asap on the alsa-devel mailing list about a way to implement 
> an userspace audio driver.
> 
> While working on lisight I noticed that for usb audio devices they made 
> a kernel space generic usbaudio driver
> and, if I'm right, they exports a userspace api to register usb audio 
> devices.
> We could do something similar in the ieee1394 framework ...
> this would be an approach similar to what have been done with raw1394 
> and video1394 ... If I understood how it works there are two kernel modules
> exporting a generic api to userspace ... used for example by libraw1394 
> and libvideo1394 .
> Our audio1394 kernel module would communicate with userspace and attach 
> userspace drivers , handling alsa device registration and,in general,
> acting as a bridge to alsa kernel functionalites.
I would strongly suggest that you try and do it in userspace. We 
(=FreeBoB) are also doing everything is userspace, and it works fine, 
even for complex setups (e.g. 32in/32out channel devices).

There is one caveat however: if you want to achieve decent latency 
(important for A/V sync) without dropouts, you almost have to use a 
kernel with the Ingo Molnar RT patch. Users that want to do serious 
audio work have to use such kernels anyway, but for mainstream users I 
consider this a serious limitation.

If you decide to implement the driver in kernel space, please don't name 
it audio1394. Especially not for a non-standard device.
> 
> I go further asking for userspace support on the alsa-devel mailing 
> list. As soon as I receive a reply , I'll forward it to you so we can 
> decide
> how to proceed.

Chances are that people reading "firewire" and "audio" in one sentence 
will direct you to the FreeBoB project. If so, you can mention that you 
had contact with us, and that we couldn't help you regarding ALSA 
support because we're struggling with that ourselves.

Greets,

Pieter



