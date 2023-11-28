Date: Tue, 28 Nov 2023 01:27:03 -0800
From: Adam Goldman <adamg@pobox.com>
Subject: Re: [PATCH] Fix missing sysfs vendor/model entries for some devices
Message-ID: <ZWWyZoFJhtwu9ciS@iguana.lan>
References: <ZWMgBK3vnYjy63AD@iguana.lan>
 <20231127104003.GA5447@workstation.local>
MIME-Version: 1.0
In-Reply-To: <20231127104003.GA5447@workstation.local>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Nov 27, 2023 at 07:40:03PM +0900, Takashi Sakamoto wrote:
> Thanks for the patch. Indeed, for the legacy layout of Configuration ROM,
> current implementation of core functionality does not pick up enough
> information from the vendor directory. I think you already know the similar
> case in the issue filed in systemd project.

Thanks for your reply and for your work maintaining the FireWire 
subsystem.

> The patch format is not compliant to Linux kernel development, while I
> would evaluate it.

Should I submit the patch again in canonical patch format[1]?

> However, I need more actual examples. Would I ask you
> to provide images of Configuration ROM retrieved by your test devices?
> I think you own Sony DCR-TRV120 and Panasonic AG-DV1DC. I maintain
> collections of Configuration ROM[2] and it is preferable to receive merge
> request in github.com service.

I've sent a merge request with the Configuration ROM images.


[1] https://docs.kernel.org/process/submitting-patches.html#the-canonical-patch-format

-- Adam



