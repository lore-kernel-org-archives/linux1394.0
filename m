Subject: Re: [PATCH v2 0/5] FireWire: clean up kernel-doc, add Documentation
 chapter
References: <20180414012722.17420-1-rd.dunlab@gmail.com>
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Message-ID: <52b34674-f1bd-311f-8bc4-9eb0ceb88c97@sakamocchi.jp>
Date: Mon, 16 Apr 2018 11:10:26 +0900
MIME-Version: 1.0
In-Reply-To: <20180414012722.17420-1-rd.dunlab@gmail.com>
Content-Language: en-US
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Randy Dunlap <rd.dunlab@gmail.com>, linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux-doc@vger.kernel.org, Randy Dunlap <rdunlap@infradead.org>

Hi,

On Apr 14 2018 10:27, Randy Dunlap wrote:
> This patch series cleans up kernel-doc warnings in several
> FireWire source files and then adds a Documentation driver-api
> chapter for FireWire.
> 
> [PATCH v3 1/5] FireWire: clean up firewire-cdev.h kernel-doc
> [PATCH v3 2/5] FireWire: clean up core-iso.c kernel-doc
> [PATCH v3 3/5] FireWire: clean up core-transaction.c kernel-doc
> [PATCH v3 4/5] FireWire: add a Documentation driver-api chapter
> [PATCH v3 5/5] FireWire: add driver-api Introduction section
> 
>   Documentation/driver-api/firewire.rst |   50 +++++++++++++++++++++++-
>   Documentation/driver-api/index.rst    |    1
>   drivers/firewire/core-iso.c           |    7 +++
>   drivers/firewire/core-transaction.c   |   10 ++++
>   include/uapi/linux/firewire-cdev.h    |   22 ++++++----
>   5 files changed, 81 insertions(+), 9 deletions(-)

I reviewed all of the five patches.

Reviewed-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>

We're on development cycle for v4.18. Your patchset will be merged into
mainline in next merge window by pull request from Stefan.


Thanks

Takashi Sakamoto



