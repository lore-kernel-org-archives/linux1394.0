Message-ID: <4F2EB196.4010306@ladisch.de>
Date: Sun, 05 Feb 2012 17:43:02 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: cdev: fix 32 bit userland on 64 bit kernel
	compat corner cases
References: <CADmzSSh_gRKxjGNk7c938mhZQhe3N-18KJrqq4UpG8L6FcCQDQ@mail.gmail.com>	<4E415305.3040404@ladisch.de>	<4E4159D1.9020208@ladisch.de>	<20110809221719.74e29be5@stein>	<4E4231DF.2060303@ladisch.de>	<20110810163444.768d583d@stein>	<4E42BA4D.7080203@ladisch.de>	<20110810234635.11ea2ea1@stein>	<20110811000604.4a5ec5b7@stein>
	<20120205163026.526ed56a@stein>
In-Reply-To: <20120205163026.526ed56a@stein>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Carl Karsten <carl@personnelware.com>

Stefan Richter wrote:
> On Aug 11 Stefan Richter wrote:
>> Clemens points out that we need to use compat_ptr() in order to safely
>> cast from u64 to addresses of a 32-bit usermode client.
>>
>> Before, our conversion went wrong
>>   - in practice if the client cast from pointer to integer such that
>>     sign-extension happened, (libraw1394 and libdc1394 at least were not
>>     doing that, IOW were not affected)
>> or
>>   - in theory on s390 (which doesn't have FireWire though) and on the
>>     tile architecture, regardless of what the client does.
>> The bug would usually be observed as the initial get_info ioctl failing
>> with "Bad address" (EFAULT).
>
> While I had "Cc: stable@kernel.org" in the posted changelog, I dropped it
> in the actual commit for whatever reason.  So this patch landed in 3.1
> mainline but not in any of the stable or longterm series.  Is it worth to
> resend it for inclusion into at least the 3.0.y longterm series?

The probability that someone writes a juju program without copying code
from one of us, on a 32-bit machine, and then updates to a 64-bit 3.0.y
kernel, is quite low, but I wouldn't be able to justify rounding down
this probability to zero.

(And I'd estimate that this discussion takes more effort than just
sending off the patch to stable@vger ... :)


Regards,
Clemens



