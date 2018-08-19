Subject: Re: [PATCH v2 0/5] FireWire: clean up kernel-doc, add Documentation
 chapter
References: <20180414012722.17420-1-rd.dunlab@gmail.com>
 <52b34674-f1bd-311f-8bc4-9eb0ceb88c97@sakamocchi.jp>
 <ed4b0f15-a875-4273-696a-65006c5f0364@infradead.org>
From: Randy Dunlap <rdunlap@infradead.org>
Message-ID: <1fc2069d-88eb-306b-a187-610324e02f1c@infradead.org>
Date: Sat, 18 Aug 2018 20:48:32 -0700
MIME-Version: 1.0
In-Reply-To: <ed4b0f15-a875-4273-696a-65006c5f0364@infradead.org>
Content-Language: en-US
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>, Randy Dunlap <rd.dunlab@gmail.com>, linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux-doc@vger.kernel.org

On 06/16/2018 04:55 PM, Randy Dunlap wrote:
> On 04/15/2018 07:10 PM, Takashi Sakamoto wrote:
>> Hi,
>>
>> On Apr 14 2018 10:27, Randy Dunlap wrote:
>>> This patch series cleans up kernel-doc warnings in several
>>> FireWire source files and then adds a Documentation driver-api
>>> chapter for FireWire.
>>>
>>> [PATCH v3 1/5] FireWire: clean up firewire-cdev.h kernel-doc
>>> [PATCH v3 2/5] FireWire: clean up core-iso.c kernel-doc
>>> [PATCH v3 3/5] FireWire: clean up core-transaction.c kernel-doc
>>> [PATCH v3 4/5] FireWire: add a Documentation driver-api chapter
>>> [PATCH v3 5/5] FireWire: add driver-api Introduction section
>>>
>>>   Documentation/driver-api/firewire.rst |   50 +++++++++++++++++++++++-
>>>   Documentation/driver-api/index.rst    |    1
>>>   drivers/firewire/core-iso.c           |    7 +++
>>>   drivers/firewire/core-transaction.c   |   10 ++++
>>>   include/uapi/linux/firewire-cdev.h    |   22 ++++++----
>>>   5 files changed, 81 insertions(+), 9 deletions(-)
>>
>> I reviewed all of the five patches.
>>
>> Reviewed-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
>>
>> We're on development cycle for v4.18. Your patchset will be merged into
>> mainline in next merge window by pull request from Stefan.
> 

Hi Stefan,

Do you plan to merge these Firewire documentation patches in the
current merge window?

thanks,
-- 
~Randy



