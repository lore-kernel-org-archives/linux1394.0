Subject: Re: [PATCH 4/5 resend] documentation: firewire: add basic
 firewire.rst to driver-api
References: <8db25b8d-56da-9c82-be38-c427c8e3dc71@infradead.org>
 <d3c5a599-1ee8-0d3c-f865-9cac9eb8c006@sakamocchi.jp>
 <cb004f53-63d5-e1bf-3992-4c7c5a940770@infradead.org>
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Message-ID: <cdc5def5-a2a4-d1e4-fea3-3159ac287f41@sakamocchi.jp>
Date: Thu, 22 Feb 2018 11:15:13 +0900
MIME-Version: 1.0
In-Reply-To: <cb004f53-63d5-e1bf-3992-4c7c5a940770@infradead.org>
Content-Language: en-US
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sf.net>
To: Randy Dunlap <rdunlap@infradead.org>, linux1394-devel@lists.sf.net, Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>

Hi,

On Feb 22 2018 11:01, Randy Dunlap wrote:
> On 02/21/2018 05:57 PM, Takashi Sakamoto wrote:
>> Hi,
>>
>> Furthermore, 'scripts/checkpatch.pl' generates three warnings.
>>
>> ```
>> $ ./scripts/checkpatch.pl /tmp/patches/*
>> ...
>> ----------------------------------------------------------------------------
>> /tmp/patches/0004-documentation-firewire-add-basic-firewire.rst-to-dri.patch
>> ----------------------------------------------------------------------------
>> WARNING: Use a single space after Cc:
>> #11:
>> Cc:    Stefan Richter <stefanr@s5r6.in-berlin.de>
>>
>> WARNING: Use a single space after Cc:
>> #12:
>> Cc:    linux1394-devel@lists.sourceforge.net
>>
>> WARNING: added, moved or deleted file(s), does MAINTAINERS need updating?
>> #20:
>> new file mode 100644
>>
>> total: 0 errors, 3 warnings, 40 lines checked
>>
>> NOTE: For some of the reported defects, checkpatch may be able to
>>        mechanically convert to the typical style using --fix or --fix-inplace.
>>
>> /tmp/patches/0004-documentation-firewire-add-basic-firewire.rst-to-dri.patch has style problems, please review.
>> ```
>>
>> One of them can be ignored (adding a new file by a developer who is not in MAINTAINERS)
>>
>> On Feb 22 2018 10:07, Randy Dunlap wrote:
>>> From: Randy Dunlap <rdunlap@infradead.org>
>>>
>>> Add a basic Firewire/IEEE 1394 driver API chapter to the Linux
>>> kernel documentation.
>>>
>>> Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
>>> Cc:    Stefan Richter <stefanr@s5r6.in-berlin.de>
>>> Cc:    linux1394-devel@lists.sourceforge.net
>>
>> However, the rest can be improved. I have never seen any case with multiple spaces between any tag and name. It's better to modify them to follow undocumented convention in Linux kernel development.
> 
> It's a tab, but I'll fix it.

Aha, I overlooked it.

Anyway, in next time, please send a cover letter together to aggregate 
each of your patch. It helps me to ask maintainers to add one 
'Reviewed-by' tag from me.


Thanks

Takashi Sakamoto

