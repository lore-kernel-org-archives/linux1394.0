Message-ID: <5319D842.2010409@hurleysoftware.com>
Date: Fri, 07 Mar 2014 09:31:30 -0500
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: Race condition between fw_device_init/fw_device_shutdown
References: <c664e63df60d2716b9757f6c771865e6@gatzka.org>	<5311F319.5000009@hurleysoftware.com>	<bd127a635afc3fcbfeb9eb8281c4c21e@gatzka.org>
	<20140305222625.1ca0469d@stein>
In-Reply-To: <20140305222625.1ca0469d@stein>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, stephan.gatzka@gmail.com
Cc: linux1394-devel@lists.sourceforge.net

On 03/05/2014 04:26 PM, Stefan Richter wrote:
> On Mar 05 Stephan Gatzka wrote:
>>
>>> I'm sorry to say this is a small fraction of the number of problems
>>> with device work.
>>>
>> ...
>>
>> Understood. And I'm absolutely willing to help to sort this out.
>> But ATM I don't know how to approach this.
>
> Perhaps we attempt to solve this small fraction¹ first, and look at the
> rest² later.  Maybe I will find some spare time for this at the weekend.
>
> --------
> ¹) the observed problem
> ²) the presumed problems

The observed problem is that multiple devices in the RUNNING state exist
for the same firewire node. I doubt that the single race condition
identified is the only way to produce the observed problem.

The only way to eliminate race conditions is by reasoning the possibilities
and designing away the races. Most race conditions will never be "observed"
even if they're happening frequently.

Regards,
Peter Hurley




