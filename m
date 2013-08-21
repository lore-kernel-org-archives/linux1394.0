MIME-Version: 1.0
Date: Wed, 21 Aug 2013 20:49:19 +0200
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: Re: Reallocation of iso resources in libraw1394
In-Reply-To: <20130821100649.3fc06046@stein>
References: <CAK6iBz-nJZz+P-TpfdpCZ-Fe1bU8LEK+x48ogBMGbSD9ibqFjw@mail.gmail.com>
	<20130821100649.3fc06046@stein>
Message-ID: <f734c7c9afacd512222eaa7770e46775@gatzka.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

> I have yet to look at the code to be sure, but from what I remember, 
> this
> part and some other parts of the libraw1394 v1 and v2 API are 
> inherently
> prone to races with bus resets.

Unfortunately, this is very true.

> 
> The libraw1394 v1/v2 API definition does not offer you any help here,
> obviously.  Furthermore, the actual behavior probably differs depending 
> on
> whether your libraw1394--kernel pair uses the raw1394 ABI, or the
> firewire-cdev ABI before introduction of
> FW_CDEV_IOC_{,DE}ALLOCATE_ISO_RESOURCE_ONCE, or the firewire-cdev ABI 
> with
> the latter ioctl.

I use a 3.4 kernel and libraw 2.0.8 with the ABI using 
ALLOCATE_ISO_RESOURCE_ONCE etc.


> BTW, when I introduced the FW_CDEV_IOC_{,DE}ALLOCATE_ISO_RESOURCE_ONCE
> kernel ABI, I possibly made a mistake as I did not include a generation
> argument into the ioctl, at least optionally.  Therefore a 
> firewire-cdev
> client cannot specify within which particular generation it wants to 
> get
> the resources allocated.  It merely gets to know after the fact in 
> which
> generation the resources were allocated, when it receives the
> FW_CDEV_EVENT_ISO_RESOURCE_ALLOCATED event.  (There is no generation
> number in struct fw_cdev_event_iso_resource either, but this event is 
> read
> in temporal sequence with FW_CDEV_EVENT_BUS_RESET events which carry 
> this
> information.)
> 
> Furthermore, FW_CDEV_EVENT_ISO_RESOURCE_ALLOCATED after
> FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE_ONCE tells whether allocation 
> succeeded
> or failed, but in case of failure, it does not say whether this is due 
> to
> clashing with a bus reset or due to resources being exhausted or due to
> some other reason.  (In contrast, FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE
> does never fail due to concurrent bus reset.  It simply retries until 
> it
> could be performed >= 1000 ms after a bus reset but before another bus
> reset.)

Yeah, but what is the behavior of FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE 
during a reallocation? Is the reallocation done autonomously in cdev?


Nevertheless, as you already sketched above, this is exactly what needs 
to be done. A generation parameter for the ioctl and better return 
values in case something went wrong to distinguish between an aborted 
transaction due to a bus reset or an exhausted resource.

I could do something on this topic if this extension would be welcomed. 
I think this would greatly improve the stability of applications using 
isochronuous transfers.

Regards,

Stephan




