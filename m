Message-ID: <4A151B12.9080605@joow.be>
Date: Thu, 21 May 2009 11:12:50 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: Get number of iso context
References: <4A0BAFDF.5070802@alunos.isel.ipl.pt>
	<4A0ED065.80606@joow.be>	<4A11CF18.9080808@alunos.isel.ipl.pt>
	<4A11DDE7.7090708@joow.be> <4A128F62.3010704@alunos.isel.ipl.pt>
In-Reply-To: <4A128F62.3010704@alunos.isel.ipl.pt>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Alaney_D=F3ria?= <27978@alunos.isel.ipl.pt>
Cc: linux1394-devel@lists.sourceforge.net

Alaney Dória wrote:
> Pieter Palmers wrote:
>> Alaney Dória wrote:
>>>
>>> Pieter Palmers wrote:
>>>> Alaney Dória wrote:
>>>>> Is this correct?  So far I thought 61883-6 units had 
>>>>> Unit_SW_Version 0x010001 like any other AV/C units, and then 
>>>>> whatever subunit types.
>>>>>
>>>>> Unit_SW_Version 0x300 is to identify the device for the Open 
>>>>> Generic Transporter specification that it's important to manage 
>>>>> mlan  devices. MLan devices are based on 61883-6 protocol for data 
>>>>> transfer, but the management it's different, the specification 
>>>>> states 0x300 as a requirement to identify the device as a mlan 
>>>>> device for the driver.
>>>>>
>>>>> Mircea, yes we can work together. I will not be at full time 
>>>>> coding, but we can work.
>>>> IMHO it would be easier and more productive to implement mLAN 
>>>> support in FFADO than to duplicate the effort. We have already 
>>>> implemented quite a lot of the infrastructure (e.g. related to AV/C) 
>>>> to do this, so it's simply a matter of having the mLAN/OGT spec and 
>>>> having the appropriate test devices.
>>>>
>>>> You would get a working userspace IEC61883-6 / AMDTP streaming 
>>>> subsystem, and indeed kernel space streaming is being worked upon. 
>>>> It doesn't really make sense to limit any FireWire audio driver to 
>>>> mLAN as it is not really an active technology anymore.
>>>>
>>>> In general the idea for the FireWire<=>ALSA kernel driver is to 
>>>> combine it with a userspace application that will do all device 
>>>> discovery and configuration. The kernel module(s) would be limited 
>>>> to performing the actual data transport from and to ALSA. We'd also 
>>>> like to come up with a "driver framework" that can cope with more 
>>>> than only IEC61883-6 / AMDTP, as that's the reality these days.
>>>>
>>>>> What I need is to allocate on alsa driver the number of streams 
>>>>> based of number of isochronous channels.
>>>> In fact, you don't. What you need is the amount of audio streams 
>>>> that ALSA should provide. This is not necessarily connected to the 
>>>> number of ISO channels as two devices can be aggregated into one and 
>>>> therefore you should add the number of audio streams present in all 
>>>> relevant channels.
>>>>
>>>> A second note is that the number of ISO contexts is not relevant to 
>>>> the amount of iso channels nor audio channels. It is e.g. possible 
>>>> to use one context in multichannel receive mode to receive all ISO 
>>>> channels required.
>>>>
>>>> In any case I think it would be good if you could join the FFADO 
>>>> efforts for a kernel-space FireWire audio driver, as that's most 
>>>> likely going to  be the fastest route to results.
>>>>
>>>> Greets,
>>>>
>>>> Pieter Palmers
>>>> FFADO developer
>>>>
>>> Well, I totally understand you point, when I was intended to work 
>>> with this project, my idea was actually to do it for FFADO and I 
>>> started to search for some documentation for starting and it was 
>>> difficult.
>> We're always available to help you 
>> (ffado-devel@lists.sourceforge.net). I think that if we point you to 
>> the right pieces of code you can be up and running in no time.
>>
>>> Another motive that I started doing it to alsa is becauseI wanted to 
>>> port the alsa mlan project from Shaun and give the same capabilities 
>>> such, making the pc act as mlan device to other computer. Well I'm 
>>> not religious, what I want is to get this working.
>> If you want it to work ASAP IMHO your best chances are FFADO. But I 
>> might be a bit biased.
>>
>> Greets,
>>
>> Pieter
>>
>>
> Ok, let do this then. if you have any documentation that might help, or 
> point me to some direction, I will take the code from svn. Another thing 
> I forget to say, the actual windows driver for this device,  support the 
> device as another sound card, this would allow to use the mixer table 
> (yamaha n8/n12)  not only for professional use but also to games, and 
> movies.

Alaney,

I have reviewed the code you reference to again (I now remember that I 
did that before), and it would surprise me if it would be able to act as 
a full driver for an mLAN device.

More specifically no device control code seems to be present: there is 
no code to configure the device's channel, samplerate, or to instruct it 
to start streaming. It could be that I'm wrong though, if so please 
correct me.

The mlan-alsa driver restricts itself to being a iec61883 streaming 
driver that can be setup from userspace to tune in on the channels on 
the wire. This is also one of the goals of the GSOC project, so it would 
be a duplicated effort if you would port this driver.

The functionality of this mlan-alsa driver exposes is already present in 
libffado. The only thing required is a small layer of configuration 
management that sets up the streaming engine to provide a specific 
stream configuration.

Part of the functionality you refer to, i.e. the pc-to-pc transport, is 
also being staged in libffado. Although not fully functionaly yet, you 
can take a look at the code in libffado/src/bounce/ to get an idea.

To get an idea on how FFADO works, I can refer you to the following LAC 
paper:
http://www.kgw.tu-berlin.de/~lac2007/papers/lac07_palmers.pdf
http://www.kgw.tu-berlin.de/~lac2007/presentations/lac07_slides_palmers.pdf

Also, if you do 'scons doc' on the SVN trunk tree, you should get the 
doxygen generated documentation. It's not fully complete, but there is 
one section that will be of interest: "Adding support for new devices to 
libffado" on the main page of the doxygen generated documents. It might 
be a bit out of date but it does provide some overview on how things fit 
together.

Personally I think that it would be very nice if you could get the 
pc-to-pc code in FFADO up and running. This would immediately provide 
people with something usable, and it would automatically benefit from 
the GSOC project to move the streaming to kernel space.

Greets,

Pieter




