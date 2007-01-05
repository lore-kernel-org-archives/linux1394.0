Message-ID: <459E7C74.4040802@joow.be>
Date: Fri, 05 Jan 2007 13:27:32 -0300
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [ANNOUNCE] New firewire stack
References: <BBAE756DD108364190F99D76BF1B410107821A@srv-com-1-bode.bode.local>	<59ad55d30612061056t692284c8k4496d223048a69a8@mail.gmail.com>	<4577F66D.3080509@joow.be>	<59ad55d30612090945j6ce88f50pd7fd3625eb198f77@mail.gmail.com>	<1165691679.12718.13.camel@virgo.csail.mit.edu>	<4593F6D1.5050205@joow.be>
	<459E10EC.8030700@s5r6.in-berlin.de>
In-Reply-To: <459E10EC.8030700@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, David Moore <dcm@MIT.EDU>, linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Pieter Palmers wrote on 2006-12-28:
>> David Moore wrote:
>>
>>>>> - For synchronisation purposes it would be nice to have more accurate
>>>>> information on the exact time of arrival of a packet.
>>>> Do you just want the cycle time?  I thought the raw iso api provided that...
>>>>
>>> Two things:
>>>
>>> If I'm not mistaken, I think libraw1394 at present requires an async
>>> write and read to get the cycle time.  It would be nice if it was read
>>> directly from the kernel.
>>>
>>> Secondly, there is currently no function that reads the cycle time and
>>> system time simultaneously so that they are synchronized.  It would be
>>> great if such a function existed so we could discover the exact receive
>>> time of an ISO packet and express it as a system time with microsecond
>>> accuracy.
>> I'd like to second this last remark again, as I'm currently bumping into 
>>   a lot of problems when trying to synchronize the firewire cycle timer 
>> with the system clock.
>>
>> The problem I have to solve is pretty simple: I need to read the cycle 
>> timer value from within a realtime priority thread. However I can't use 
>> the normal async read feature because that's not realtime safe (can 
>> block for a long time). The solution I have is to periodically (e.g. 
>> once every millisecond) update a cached version, along with the system 
>> time this cache was updated. Feed that into a delay locked loop and you 
>> get a system that can predict the cycle timer based upon the system 
>> time. Reading the system time is (should be) realtime safe.
>>
>> The main issue is that the time difference between reading the cycle 
>> timer and reading the system clock is not constant (at all), making it 
>> very difficult to get a good prediction.
>>
>> So once again a vote for a way to obtain the cycle time and the system 
>> time when the cycle time is read, such that the difference between the 
>> actual read and the returned system time is constant.
> 
> Pieter or David,
> 
> could you add this feature request as a "bug" (which it is, in a sense)
> at bugzilla.kernel.org? That way we (or at least I) don't lose sight of
> it. Whether there will be anybody so kind to implement it in the old
> driver stack is another matter. At the very least we can make sure it
> gets implemented by someone in the new stack before the new stack's ABI
> is frozen.

Copy pasted David's original comments to a bug report:

http://bugzilla.kernel.org/show_bug.cgi?id=7773

            Summary: read the cycle time and system time simultaneously
     Kernel Version: 2.6.20
             Status: NEW
           Severity: normal
              Owner: drivers_ieee1394@kernel-bugs.osdl.org
          Submitter: pieterp@joow.be


Libraw1394 at present requires an async write and read to get the cycle 
time.
It would be nice if it was read directly from the kernel.

Secondly, there is currently no function that reads the cycle time and 
system
time simultaneously so that they are synchronized.  It would be great if 
such a
function existed so we could discover the exact receive time of an ISO 
packet
and express it as a system time with microsecond accuracy.

------- You are receiving this mail because: -------
You reported the bug, or are watching the reporter.





