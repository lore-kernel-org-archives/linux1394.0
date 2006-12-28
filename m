Message-ID: <4593F6D1.5050205@joow.be>
Date: Thu, 28 Dec 2006 13:54:41 -0300
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [ANNOUNCE] New firewire stack
References: <BBAE756DD108364190F99D76BF1B410107821A@srv-com-1-bode.bode.local>	<59ad55d30612061056t692284c8k4496d223048a69a8@mail.gmail.com>	<4577F66D.3080509@joow.be>	<59ad55d30612090945j6ce88f50pd7fd3625eb198f77@mail.gmail.com>
	<1165691679.12718.13.camel@virgo.csail.mit.edu>
In-Reply-To: <1165691679.12718.13.camel@virgo.csail.mit.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

David Moore wrote:

> 
>>> - For synchronisation purposes it would be nice to have more accurate
>>> information on the exact time of arrival of a packet.
>> Do you just want the cycle time?  I thought the raw iso api provided that...
>>
> 
> Two things:
> 
> If I'm not mistaken, I think libraw1394 at present requires an async
> write and read to get the cycle time.  It would be nice if it was read
> directly from the kernel.
> 
> Secondly, there is currently no function that reads the cycle time and
> system time simultaneously so that they are synchronized.  It would be
> great if such a function existed so we could discover the exact receive
> time of an ISO packet and express it as a system time with microsecond
> accuracy.

I'd like to second this last remark again, as I'm currently bumping into 
  a lot of problems when trying to synchronize the firewire cycle timer 
with the system clock.

The problem I have to solve is pretty simple: I need to read the cycle 
timer value from within a realtime priority thread. However I can't use 
the normal async read feature because that's not realtime safe (can 
block for a long time). The solution I have is to periodically (e.g. 
once every millisecond) update a cached version, along with the system 
time this cache was updated. Feed that into a delay locked loop and you 
get a system that can predict the cycle timer based upon the system 
time. Reading the system time is (should be) realtime safe.

The main issue is that the time difference between reading the cycle 
timer and reading the system clock is not constant (at all), making it 
very difficult to get a good prediction.

So once again a vote for a way to obtain the cycle time and the system 
time when the cycle time is read, such that the difference between the 
actual read and the returned system time is constant.

Thanks,

Pieter



