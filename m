Date: Wed, 29 Nov 2023 22:24:06 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH] Fix missing sysfs vendor/model entries for some devices
Message-ID: <20231129132406.GB8078@workstation.local>
References: <ZWMgBK3vnYjy63AD@iguana.lan>
 <20231127104003.GA5447@workstation.local>
 <ZWWyZoFJhtwu9ciS@iguana.lan>
MIME-Version: 1.0
In-Reply-To: <ZWWyZoFJhtwu9ciS@iguana.lan>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adam Goldman <adamg@pobox.com>
Cc: linux1394-devel@lists.sourceforge.net

Hi,

On Tue, Nov 28, 2023 at 01:27:03AM -0800, Adam Goldman wrote:
> On Mon, Nov 27, 2023 at 07:40:03PM +0900, Takashi Sakamoto wrote:
> > The patch format is not compliant to Linux kernel development, while I
> > would evaluate it.
> 
> Should I submit the patch again in canonical patch format[1]?
 
Thanks for your care, however at this time I prepared remote branch and
applied your patch[1]. I'd like to review it carefully so that it brings
the other regressions since it has an effect to modalias for unit and
device attributes for node exported via sysfs. After enough testing, I'll
merge it to PR for v6.8 kernel.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git/log/?h=topic/support-legacy-layout-of-configuration-rom


Thanks

Takashi Sakamoto



