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
 <dcf788bf-6bec-7842-64b8-8bfddd2d8405@infradead.org>
 <c0d5db19-7b7e-3f9b-7d1a-890714a3075c@sakamocchi.jp>
 <b4bf74e0-d700-8973-be9e-e4cf94aa728d@infradead.org>
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Message-ID: <482846f1-8138-7321-6e53-d6da18fe7ea4@sakamocchi.jp>
Date: Wed, 21 Feb 2018 10:30:43 +0900
MIME-Version: 1.0
In-Reply-To: <b4bf74e0-d700-8973-be9e-e4cf94aa728d@infradead.org>
Content-Language: en-US
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sf.net>
To: Randy Dunlap <rdunlap@infradead.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sf.net

Hi,

On Feb 21 2018 10:25, Randy Dunlap wrote:
> On 01/18/2018 06:04 PM, Takashi Sakamoto wrote:
>> On Jan 19 2018 07:11, Randy Dunlap wrote:
>>>>    Firewire char device data structures
>>>>    ====================================
>>>>
>>>> +.. include:: /ABI/stable/firewire-cdev
>>>> +    :literal:
>>>> +
>>>>    .. kernel-doc:: include/uapi/linux/firewire-cdev.h
>>>>        :internal:
>>>>
>>>>    Firewire device probing and sysfs interfaces
>>>>    ============================================
>>>>
>>>> +.. include:: /ABI/stable/sysfs-bus-firewire
>>>> +    :literal:
>>>> +
>>>>    .. kernel-doc:: drivers/firewire/core-device.c
>>>>        :export:
>>>
>>> Having the ABI interfaces here makes sense to me, but I would move them
>>> around a little bit, like put /ABI/stable/firewire-cdev after the firewire-cdev.h
>>> header file and /ABI/stable/sysfs-bus-firewire after core-device.c.
>>>
>>> Otherwise looks good to me.
>>> Acked-by: Randy Dunlap <rdunlap@infradead.org>
>>> Tested-by: Randy Dunlap <rdunlap@infradead.org>
>>
>> Feel free to post your version 2 patchset, including my texts. Then I'll review and test them.
> 
> Hi,
> 
> I'll post version 2 of this patchset tomorrow, but I can't include your patch
> unless you add a Signed-off-by: <your name and email address>.

No worries to post without my signature because I'd like to add it after 
finishing my reviewing when working together.

> [sorry for the delay; I had a hardware problem]

Don't mind your delay. People have their own issues to work daily ;-D


Thanks

Takashi Sakamoto

