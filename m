Message-ID: <484C3C92.4080505@s5r6.in-berlin.de>
Date: Sun, 08 Jun 2008 22:09:54 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] firewire: Try #1: add support for ISO resource management
References: <20080513152428.GA6427@redhat.com>
	<59ad55d30805221116j42f5ed6fr867072cd4bd0b148@mail.gmail.com>
	<4835C2DC.8020202@s5r6.in-berlin.de>
In-Reply-To: <4835C2DC.8020202@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Kristian Høgsberg wrote:
>> On Tue, May 13, 2008 at 11:24 AM, Jay Fenlason <fenlason@redhat.com> 
>> wrote:
>>> --- linux-2.6.25.i686/include/linux/firewire-cdev.h     2008-04-16 
>>> 22:49:44.000000000 -0400
>>> +++ ../../../firewire/firewire-2008-05-06/firewire-cdev.h       
>>> 2008-05-09 13:46:30.000000000 -0400
>>> @@ -29,6 +29,9 @@
>>>  #define FW_CDEV_EVENT_RESPONSE         0x01
>>>  #define FW_CDEV_EVENT_REQUEST          0x02
>>>  #define FW_CDEV_EVENT_ISO_INTERRUPT    0x03
>>> +#define FW_CDEV_EVENT_IRM_RESPONSE     0x04
>>
>> I'm thinking that it might be better to just make the allocate ioctl
>> blocking and skip this event... but not 100% sure... and if we keep
>> it, I think we should just use the resource_status struct for this and
>> add an FW_CDEV_EVENT_RESOURCE_ALLOCATED event that we send when the
>> first successful allocation happens.
> 
> I'm not a userspace developer but I too think that a blocking ioctl (or 
> blocking ioctls, if there are more than one necessary or sensible, e.g. 
> for allcoation vs. deallocation...?) is more convenient for userspace. 
> Then the only event that needs to go to userspace unsolicited would be 
> when re-allocation failed for some reason.

Actually I am beginning to have second thoughts about it.  An allocation 
(and in case of bandwidth, also a deallocation) has to be deferred until 
at least 1000ms after the last bus reset.  This could become a delay of 
more than a second if several bus resets happen in close succession 
(depending on implementation details of the kernel's retry strategy).

Would userspace be OK with the restriction that this ioctl might block 
for an unknown period in the seconds range?  The application could 
partially avoid it by doing the bus reset check itself, but since a bus 
reset might happen anytime, the application could not reliably prevent 
the blocking.  Also, one aim of the API was that most applications don't 
need bus reset event handlers.

If we make the ioctl non-blocking, then we can probably still work with 
a single event datatype which is sent when
   - allocation of an isochronous resource succeeded or failed,
   - auto-reallocation of an isochronous resource failed,
   - deallocation of an isochronous resource succeeded or failed.
The resource is identified by a handle (given out by the kernel at the 
allocation request, in case of untracked resources also at a 
deallocation request) and optionally by a closure (given by the client). 
One or two data fields in the event indicates which of the 5 subtypes of 
event this is (two data fields if we want to further qualify the reason 
of failure).

With the non-blocking scheme, the client could be implemented either 
optimistic (assume that an iso resource allocation succeeds; if not, 
react later on failure the same way as it should react on 
auto-reallocation failure) or cautious (delay further setup work until 
an "allocation succeeded" event arrives).

PS:
We should create another ioctl which reads all 1394a IRM registers, i.e. 
the iso resource registers, the topology map, broadcast_channel, and 
whatnot.  But in a separate patch.
-- 
Stefan Richter
-=====-==--- -==- -=---
http://arcgraph.de/sr/



