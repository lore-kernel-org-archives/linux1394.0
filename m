Message-ID: <4835C2DC.8020202@s5r6.in-berlin.de>
Date: Thu, 22 May 2008 21:00:44 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] firewire: Try #1: add support for ISO resource management
References: <20080513152428.GA6427@redhat.com>
	<59ad55d30805221116j42f5ed6fr867072cd4bd0b148@mail.gmail.com>
In-Reply-To: <59ad55d30805221116j42f5ed6fr867072cd4bd0b148@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Kristian Høgsberg wrote:
> On Tue, May 13, 2008 at 11:24 AM, Jay Fenlason <fenlason@redhat.com> wrote:
>> --- linux-2.6.25.i686/include/linux/firewire-cdev.h     2008-04-16 22:49:44.000000000 -0400
>> +++ ../../../firewire/firewire-2008-05-06/firewire-cdev.h       2008-05-09 13:46:30.000000000 -0400
>> @@ -29,6 +29,9 @@
>>  #define FW_CDEV_EVENT_RESPONSE         0x01
>>  #define FW_CDEV_EVENT_REQUEST          0x02
>>  #define FW_CDEV_EVENT_ISO_INTERRUPT    0x03
>> +#define FW_CDEV_EVENT_IRM_RESPONSE     0x04
> 
> I'm thinking that it might be better to just make the allocate ioctl
> blocking and skip this event... but not 100% sure... and if we keep
> it, I think we should just use the resource_status struct for this and
> add an FW_CDEV_EVENT_RESOURCE_ALLOCATED event that we send when the
> first successful allocation happens.

I'm not a userspace developer but I too think that a blocking ioctl (or 
blocking ioctls, if there are more than one necessary or sensible, e.g. 
for allcoation vs. deallocation...?) is more convenient for userspace. 
Then the only event that needs to go to userspace unsolicited would be 
when re-allocation failed for some reason.

[...]
>> +/*
>> + * These bits may be set on the flags variable of channel and bandwidth
>> + * allocation requests.
>> + *
>> + * If FW_IRM_REALLOC_AFTER_RESET is set, the kernel
>> + * will attempt to automatically reallocate the resource after a bus reset,
>> + * and will send FW_CDEV_EVENT_RESOURCE_{LOST,REALLOCATED} events to show
>> + * whether succeeded or failed.
>> + * if FW_IRM_KEEP_ALLOCATED is set, the kernel will not attempt to
>> + * automatically free the resource when the device node is closed.  You
>> + * should set this flag if the resource is going to be used by an external
>> + * device (like a camera) that will continue to use the resource even if the
>> + * host computer crashes.
>> + */
>> +#define FW_IRM_REALLOC_AFTER_RESET     0x01
> 
> I don't think you would ever not want this.  The less user space has
> to deal with bus resets the better.

I agree; it's hard to picture why an application wouldn't want to get it 
re-allocated automatically.

>> +#define FW_IRM_KEEP_ALLOCATED          0x02

BTW, what's the policy with _KEEP_ALLOCATED resources?  Do we continue 
re-allocation of those forever?  I suppose that's what the allocator 
would want.  Userspace would need the ability to deallocate resources 
which it didn't allocate then.  Also, the brute but simple method of 
forcing a bus reset to free orphan resources wouldn't work then anymore.

An alternative would be that _KEEP_ALLOCATED keeps the resource only 
until the next bus reset after close().  Which would make it less 
dangerous --- and less useful...

>> +/* These are the requests you can make with an FW_CDEV_IOC_IRM_CALL ioctl */
> 
> These should all be toplevel ioctl numbers. No need to introcude
> nested command codes, there's plenty of ioctl numbers.  They can use
> the same struct if that's convenient.

(This answers a question of mine in a previous mail.)
-- 
Stefan Richter
-=====-==--- -=-= =-==-
http://arcgraph.de/sr/



