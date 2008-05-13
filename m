Message-ID: <4829E3F0.3040500@joow.be>
Date: Tue, 13 May 2008 20:54:40 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [patch] firewire: Try #1: add support for ISO resource management
References: <20080513152428.GA6427@redhat.com>	<7BC6FD9E-B40C-4655-89F6-E8F661FAF809@mit.edu>	<20080513171528.GA12727@redhat.com>	<BB545CF4-A1AA-4779-A85D-66E68AE620EC@MIT.EDU>
	<4829DCB0.7060409@s5r6.in-berlin.de>
In-Reply-To: <4829DCB0.7060409@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Jay Fenlason <fenlason@redhat.com>, David Moore <dcm@MIT.EDU>, linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> David Moore wrote:
>> On May 13, 2008, at 10:15 AM, Jay Fenlason wrote:

>>>> 1.  For FW_IRM_ALLOCATE_CHANNEL, I suggest that "data" be a bitmask  
>>>> of
>>>> acceptable channels instead of just the desired channel number.  The
>>>> allocation will then pick any of those acceptable channels.  This  
>>>> will
>>>> save userspace quite a bit of work.  It might be wise to include a
>>>> second unused data field in the struct in case the number of channels
>>>> is increased beyond 64 in a future release of the spec.
>>> I thought about that, but I worried about confusion between "Allocate
>>> one of these channels" vs "allocate all of these channels".  Maybe I
>>> should implement both, just so the users will be able to see the
>>> difference?
>>>
>> Yeah, that's not a bad idea.  Although I can't really think of any  
>> current application where a device uses more than one channel  
>> simultaneously.
> 
> Can someone from the audio folks comment whether there is a need to 
> request several channels at once, as a single combined resource?

I have devices that use two channels in each direction simultaneously. 
However, I don't see a need for these channels to be allocated together, 
since "logically" even these devices can be considered as two separate 
devices.

The only scenario where one would need this is where one has an 
all-or-nothing allocation, but I don't see such a scenario. And even if 
so, channels can be allocated one at a time. There is no advantage in 
doing it all at once in the kernel as far as I can tell.

Greets from audio land,

Pieter



