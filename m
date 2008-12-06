Message-ID: <493A763A.2030103@joow.be>
Date: Sat, 06 Dec 2008 13:55:22 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [FFADO] #78: Port FFADO to the new firewire stack
References: <058.5e0cf4f05fc4fd0f2e098112d386177c@ffado.org>	<067.2ab2d3805b4c0a82df0b2c295e966907@ffado.org>
	<49340CC1.4020900@s5r6.in-berlin.de>
In-Reply-To: <49340CC1.4020900@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sf.net, ffadotrac@ffado.org, ffado-devel@lists.sf.net

Stefan Richter wrote:
> FFADO wrote:
>> Comment (by dx9s):
>>  This is just the stack between user space <-> libraw <-> and the new linux
>>  OHCI driver?!
> 
> Current:
> ffado -- libraw1394 --|-- raw1394 -- ieee1394 -- ohci1394
> 
> Alternatively (may not fully work at the moment, but should get fixed):
> ffado -- libraw1394 --|-- firewire-core -- firewire-ohci
> 
> "Port ffado to the new stack" likely means:
> ffado --|-- firewire-core -- firewire-ohci
> 
> --|-- denotes the boundary between userspace and kernelspace.

I'm starting to lean towards the following scheme for the future:
libffado -+- libraw1394 --|-- [old or new stack]
           \- libasound  --|-- ffado_alsa_module -- firewire-ohci


The first 'line' using libraw1394 would use the raw1394 abstraction to 
manage the devices and configure them properly (the bulk of the current 
ffado code).

libffado would use alsa's HWDEP interface to communicate with a kernel 
space module that implements the firewire streaming code. It would be 
configured by libffado according to the available devices, and it would 
implement a normal ALSA interface to userspace.

My main motivations for this are:
1) implementing the ALSA interface means instant support for all 
available audio API's. i.e. less maintenance
2) implementing a kernel module removes the need for very low latency 
configurations used.

Comment on (2):
I have observed that some host controllers (almost all except for the 
TI's) don't like very large DMA programs. For one reason or the other 
FFADO works better if I limit the size of the DMA programs to 64 
'cycles'. However this corresponds to a max userspace scheduling latency 
of 64/2*125us = 4ms (the /2 is due to the double buffer update scheme.). 
This means that on less low-latency kernels we can't ever get a reliable 
setup, no matter how large the audio buffers are.

Implementing streaming in kernel space can alleviate this a bit due to 
the better scheduling options. It would also allow to find the best 
buffering scheme for this particular application. I have the feeling 
that the buffering issues I observe have something to do with the 
scatter-gather DMA used in the old 1394 stack.

For audio streaming I would like to use a preallocated/preinitialized 
descriptor linked list since I can completely configure it up-front. I 
also want to use the ALSA buffer allocation for the payload since that 
will result in zero-copy I/O whenever possible. In general I think I can 
gain a lot by adapting the driver to my specific use case. The current 
method simply uses too much resources (both memory- and CPU-wise).

But all of this is not for the near future.

Greets,

Pieter

