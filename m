Message-ID: <482F0F16.30502@s5r6.in-berlin.de>
Date: Sat, 17 May 2008 19:00:06 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] firewire: Try #1: add support for ISO resource management
References: <20080513152428.GA6427@redhat.com>	<7BC6FD9E-B40C-4655-89F6-E8F661FAF809@mit.edu>	<20080513171528.GA12727@redhat.com>	<BB545CF4-A1AA-4779-A85D-66E68AE620EC@MIT.EDU>
	<4829DCB0.7060409@s5r6.in-berlin.de> <4829E3F0.3040500@joow.be>
In-Reply-To: <4829E3F0.3040500@joow.be>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Jay Fenlason <fenlason@redhat.com>, David Moore <dcm@MIT.EDU>, linux1394-devel@lists.sourceforge.net

Pieter Palmers wrote:
> Stefan Richter wrote:
>>>> David Moore wrote:
>>>>> 1.  For FW_IRM_ALLOCATE_CHANNEL, I suggest that "data" be a 
>>>>> bitmask  of acceptable channels instead of just the desired
>>>>> channel number.  The allocation will then pick any of those
>>>>> acceptable channels.  This will save userspace quite a bit
>>>>> of work.
...
>> Can someone from the audio folks comment whether there is a need to 
>> request several channels at once, as a single combined resource?
> 
> I have devices that use two channels in each direction simultaneously. 
> However, I don't see a need for these channels to be allocated together, 
> since "logically" even these devices can be considered as two separate 
> devices.
> 
> The only scenario where one would need this is where one has an 
> all-or-nothing allocation, but I don't see such a scenario.
...

OK.  Not providing the option of allocating several channels at once 
makes the option of "allocate one channel out of these few¹ (I don't 
really care which one, just tell me which one you got)" viable from the 
POV of API simplicity.

So if we can provide the latter option without too much bulk of kernel 
code, then we should do so.  And I imagine a tiny bit of retry logic 
should do the trick.

¹) David, that's what you meant, right?
-- 
Stefan Richter
-=====-==--- -=-= =---=
http://arcgraph.de/sr/



