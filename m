Message-ID: <4A0ED065.80606@joow.be>
Date: Sat, 16 May 2009 16:40:37 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: Get number of iso context
References: <4A0BAFDF.5070802@alunos.isel.ipl.pt>
In-Reply-To: <4A0BAFDF.5070802@alunos.isel.ipl.pt>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Alaney_D=F3ria?= <27978@alunos.isel.ipl.pt>
Cc: linux1394-devel@lists.sourceforge.net

Alaney Dória wrote:
> Is this correct?  So far I thought 61883-6 units had Unit_SW_Version 
> 0x010001 like any other AV/C units, and then whatever subunit types.
> 
> Unit_SW_Version 0x300 is to identify the device for the Open Generic 
> Transporter specification that it's important to manage mlan  devices. 
> MLan devices are based on 61883-6 protocol for data transfer, but the 
> management it's different, the specification states 0x300 as a 
> requirement to identify the device as a mlan device for the driver.
> 
> Mircea, yes we can work together. I will not be at full time coding, but 
> we can work.

IMHO it would be easier and more productive to implement mLAN support in 
FFADO than to duplicate the effort. We have already implemented quite a 
lot of the infrastructure (e.g. related to AV/C) to do this, so it's 
simply a matter of having the mLAN/OGT spec and having the appropriate 
test devices.

You would get a working userspace IEC61883-6 / AMDTP streaming 
subsystem, and indeed kernel space streaming is being worked upon. It 
doesn't really make sense to limit any FireWire audio driver to mLAN as 
it is not really an active technology anymore.

In general the idea for the FireWire<=>ALSA kernel driver is to combine 
it with a userspace application that will do all device discovery and 
configuration. The kernel module(s) would be limited to performing the 
actual data transport from and to ALSA. We'd also like to come up with a 
"driver framework" that can cope with more than only IEC61883-6 / AMDTP, 
as that's the reality these days.

> What I need is to allocate on alsa driver the number of streams based of 
> number of isochronous channels.
In fact, you don't. What you need is the amount of audio streams that 
ALSA should provide. This is not necessarily connected to the number of 
ISO channels as two devices can be aggregated into one and therefore you 
should add the number of audio streams present in all relevant channels.

A second note is that the number of ISO contexts is not relevant to the 
amount of iso channels nor audio channels. It is e.g. possible to use 
one context in multichannel receive mode to receive all ISO channels 
required.

In any case I think it would be good if you could join the FFADO efforts 
for a kernel-space FireWire audio driver, as that's most likely going to 
  be the fastest route to results.

Greets,

Pieter Palmers
FFADO developer



