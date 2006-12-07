Message-ID: <4577F66D.3080509@joow.be>
Date: Thu, 07 Dec 2006 12:09:33 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [ANNOUNCE] New firewire stack
References: <BBAE756DD108364190F99D76BF1B410107821A@srv-com-1-bode.bode.local>
	<59ad55d30612061056t692284c8k4496d223048a69a8@mail.gmail.com>
In-Reply-To: <59ad55d30612061056t692284c8k4496d223048a69a8@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:

>On 12/5/06, Hänel Matthias <mhaenel@baumeroptronic.de> wrote:
>  
>
>>Hi Kristian,
>>
>>    
>>
>>>I meant to Cc linux1394-devel and linux1394-user on this announcement,
>>>but it slipped my mind:
>>>
>>>  http://lkml.org/lkml/2006/12/5/7
>>>
>>>It's a new, small firewire stack, written with focus on simplicity and
>>>correctness.
>>>      
>>>
>>thank you for submitting your new stack. From my point of view it looks
>>pretty neat and clean. It'll take some time to investigate all features
>>and make sure we don't forget anything.
>>    
>>
>
>Sounds great.  Let me know what you think.  Keep in mind that it's
>still work in progress, specifically, iso reception and endian/64-bit
>cleanliness isn't done yet.
>
>  
>
>>The first thing can see is that switching from per-OHCI board to per Node
>>"Raw-like" driver it is complicated to port libraw1394. I think this must
>>been done when there is a switch to libraw1394 v2.0.0 or something like
>>that. Otherwise you will brake every of todays userspace application like
>>freebob or nevertheless my applications as well ;)
>>    
>>
>
>Yes, good catch.  The default userspace interface for raw IO is
>per-node based.  It works with udev to create and remove device nodes
>as devices are plugged and unplugged.  Once you open the device,
>there's an ioctl that will give you the raw config rom contents for
>you to inspect.  Bus resets will generate an event, but in general,
>you won't have to do bus rescans or update your node IDs - the kernel
>tracks this for you and provides the device file as a non-changing
>reference to the device.  This should be a big win for any application
>out there that tries to keep track of a device on the bus across bus
>resets and what not.
>
>Another big plus is that my stack doesn't do IO after bus resets to
>rediscover devices.  Instead, it relies on the topology information in
>the self ID packets to analyze the bus structure before and after the
>reset to find out what got plugged and what got unplugged.  Since
>userspace applications can take advantage of this by using the
>per-node device file, applications doesn't have to do IO after bus
>reset either.  This completely eliminates the traffic burst after bus
>reset, and leave the bus bandwidth available for protocols that
>actually need to do traffic after reset (such as iec61883 plugs and
>sbp2 reconnection).
>  
>
I haven't found the time to look into this new stack, but I'm really in 
favor of the per-node approach. I think that will make my life a lot 
easier ;). We'll still need a general iso device though.

>However cool this is, I realize that apps and libraries can't just
>switch from one day to the other. It should be possible, though, to
>provide a libraw1394 API (and probably ABI) compatible library that
>use this interface.  The per-node device file interface by default
>sends to the node associated with the device file, but I think it
>makes sense to alternatively let applications override this and
>provide a generation and node ID as the destination.  Some protocols
>require you to put node IDs in the packet, in which case you want to
>ensure that the stack will only send the packet in the generation for
>which those node IDs are valid.
>
>Using this node ID + generation interface plus the device file
>corresponding to the local node, I think it should be possible to
>build a libraw1394 compatible library.  That way we can move
>applications to the new stack immediately, and they can then take
>advantage of the per-node device file interface when (and if) down the
>road.
>  
>
A compatibility layer would be needed to make sure the current freebob 
version (1.0) remains usable, but for the next generation there is not 
really a need for it. freebob2 incorporates it's own firewire 
abstraction that can be adapted to a new interface quite easily.

There are some issues with the current stack that limit the preformance 
from the freebob point of view. Our requirements are more related to 
latency and performance. I'll try and come up with a 'wishlist', but for 
the moment I don't have the time to do so.

Some things I can easily recall:
- OHCI supports a receive mode where you can receive a fixed leading 
part of the packets into one buffer, and the remaining part into another 
one. This would be great to have available, because that allows to 
receive the iec61883 headers separate from the payload. Freebob 
currently performs this operation in software.
- For synchronisation purposes it would be nice to have more accurate 
information on the exact time of arrival of a packet.
- The current rawiso interface makes it very difficult to control the 
number of packets that are received before userspace is notified. It 
requires very carefull setting of the buffer sizes and maxpacket sizes.
- I might like a mode where we can access & control the descriptors from 
userspace. some sort of ringbuffer approach were userspace is 
responsible for making sure the iso packets are read/written in time.  
Note that this hasn't had much thought yet.

Pieter



