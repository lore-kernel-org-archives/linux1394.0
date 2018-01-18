Subject: Re: [PATCH 4/4] firewire: add a Firewire/IEEE 1394 driver-api chapter
References: <bc5e5ede-6f22-476d-f6f2-e65e57d995b6@infradead.org>
 <5b583ae0-87bc-4443-563d-55a84a7e6d5b@infradead.org>
 <20180117211942.0d353c2b@kant>
 <a08e0f89-154e-373e-259d-652e0a9c726e@infradead.org>
 <8cd46a6b-5655-11ba-b0d7-8bafb8d7299a@sakamocchi.jp>
 <20180118000831.438d6309@kant>
 <5d5cf203-e0fe-1403-1515-1bac0b50b3b2@sakamocchi.jp>
 <42a7242c-c73d-c64f-0ba1-a49082a84b39@infradead.org>
 <2bc7d324-84dd-a8da-ad78-f3ed07c50c66@sakamocchi.jp>
From: Randy Dunlap <rdunlap@infradead.org>
Message-ID: <dcf788bf-6bec-7842-64b8-8bfddd2d8405@infradead.org>
Date: Thu, 18 Jan 2018 14:11:19 -0800
MIME-Version: 1.0
In-Reply-To: <2bc7d324-84dd-a8da-ad78-f3ed07c50c66@sakamocchi.jp>
Content-Language: en-US
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sf.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>, Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sf.net

On 01/17/2018 08:45 PM, Takashi Sakamoto wrote:
> On Jan 18 2018 13:37, Randy Dunlap wrote:
>> On 01/17/2018 05:52 PM, Takashi Sakamoto wrote:
>>> On Jan 18 2018 08:08, Stefan Richter wrote:
>>>> On Jan 18 Takashi Sakamoto wrote:
>>>>> I have one nitpicking. One of your patch includes TBD in its
>>>>> 'introduction and overview chapter'[2], while it's better to complete
>>>>> documentation when committing to upstream. Do you have a plan to fill it
>>>>> near future? Or you'd like someone to do it alternatively?
>>>>
>>>> Good point.  My preferred solution here would be to just remove this
>>>> subheading and TBD.
>>>
>>> If you don't mind, I can propose my patch to fulfill the content of TBD part, quoting a report which I've wrote[1] with some appropriate changes.
>>>
>>
>> I think that would be a wonderful patch.  :)
> 
> What do you think about the below?

I have a few comments below, besides the typos that I pointed out yesterday.


> diff --git a/Documentation/driver-api/firewire.rst b/Documentation/driver-api/firewire.rst
> index 7233b66dcf44..594e911e725d 100644
> --- a/Documentation/driver-api/firewire.rst
> +++ b/Documentation/driver-api/firewire.rst
> @@ -5,17 +5,32 @@ Firewire (IEEE 1394) driver Interface Guide
>  Introduction and Overview
>  =========================
> 
> -TBD
> +Linux FireWire subsystem adds some interfaces into Linux system to use/maintain
> +any resource on IEEE 1394 bus.
> +
> +The main purpose of these interfaces is to access address space on each of node
> +on IEEE 1394 bus by ISO/IEC 13213 (IEEE 1212) procedure, and to control
> +isochronous resources on the bus by IEEE 1394 procedure.
> +
> +Two types of interfaces are added, according to consumers of the interface. A
> +set of userspace interface is available via `firewire character devices`. A set
> +of kernel interface is available via exported symbols in `firewire-core` module.
> 
>  Firewire char device data structures
>  ====================================
> 
> +.. include:: /ABI/stable/firewire-cdev
> +    :literal:
> +
>  .. kernel-doc:: include/uapi/linux/firewire-cdev.h
>      :internal:
> 
>  Firewire device probing and sysfs interfaces
>  ============================================
> 
> +.. include:: /ABI/stable/sysfs-bus-firewire
> +    :literal:
> +
>  .. kernel-doc:: drivers/firewire/core-device.c
>      :export:

Having the ABI interfaces here makes sense to me, but I would move them
around a little bit, like put /ABI/stable/firewire-cdev after the firewire-cdev.h
header file and /ABI/stable/sysfs-bus-firewire after core-device.c.

Otherwise looks good to me.
Acked-by: Randy Dunlap <rdunlap@infradead.org>
Tested-by: Randy Dunlap <rdunlap@infradead.org>

Thanks.
-- 
~Randy

