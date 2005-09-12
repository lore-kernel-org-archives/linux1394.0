Message-ID: <43253E9F.5090806@monom.org>
From: Daniel Wagner <wagi@monom.org>
MIME-Version: 1.0
Subject: Re: hotplug events missing
References: <200509112318.47650.wagi@monom.org> <4324B040.1040102@s5r6.in-berlin.de>
In-Reply-To: <4324B040.1040102@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep 12 01:40:05 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, freebob-devel@lists.sourceforge.net

Stefan Richter wrote:

> Daniel Wagner wrote:
> ...
>
>> For example a BeBoB device can change its AV/C model due sample 
>> frequency change and to inform about the AV/C model change the driver 
>> generates a bus reset. So after a bus reset the freebob driver should 
>> get informed that it should rediscover the devices. (BTW, the TA has 
>> a document where they list the most common problems. And guess what: 
>> the *not* rediscovering of devices after a bus reset is one of them...)
>
>
> But don't have freebob client applications some sort of bus reset 
> handler anyway?


No, currently the client application don't have any bus reset handler. 
Well, this could also be a possible solution that the clients call the 
device discovery code. But what happends if no application is running an 
a bus reset occurs?

>
>> Would a patch which sends a new event type (e.g. the KOBJ_CHANGE) 
>> after a bus reset to userland  exceptable? 
>
>
> Do you need to start new apps on each bus reset? This may be a bit 
> costly, considering how frequently bus resets might occur for various 
> reasons.

I thought the nodemgr does not send for every bus reset an event.
 
from static int nodemgr_host_thread(void *__hi):

              /* Pause for 1/4 second in 1/16 second intervals,
                 * to make sure things settle down. */
 

>
> How is the AV/C model change manifesting? If the node increases its 
> ROM generation in the bus info block, then nodemgr should issue 
> 'remove' and 'add' events for all unit directories to hotplug by way 
> of Linux' driver core


For example, the AV/C model can change if  the number of channels 
switches from 44.1.kHz to 192 kHz sampling frequency. The reason is that 
the device does not have enough cpu power to handle the same number of 
channels for all frequencies. The config com generation count can change 
but it is not necessary. It depends on other factors as well.

>> 2) The nodemgr code seems not to handle node removes at all WRT 
>> sysfs. Is this observation correct? I suspect the lack of the code is 
>> that there is a more or less complicated problem somewhere. If there 
>> isn't a real problem just a missing feature I would also like to send 
>> a patch for this.
>
>
> Do you mean physical removal of devices? Nodemgr puts those node 
> entries into "limbo" instead of removing them entirely. A sysfs 
> attribute called 'in_limbo' should appear in the sysfs directory of a 
> node that was removed. Should the node appear again later, its 
> 'in_limbo' attribute is deleted again.
>
> The user can get rid of in_limbo sysfs entries by the command
> # echo ${GUID} > /sys/bus/ieee1394/destroy_node

Yes, I saw the GUID still there after I have removed the device. Thanks 
for the clarification.

cheers,
daniel



