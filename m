Message-ID: <59ad55d30701221408v75c5d851xb7ba33f42877ca14@mail.gmail.com>
Date: Mon, 22 Jan 2007 17:08:22 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH 0/7] firewire: amended patch series
In-Reply-To: <tkrat.f8892943ba94d712@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.f8892943ba94d712@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 1/21/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> 1/7 firewire: whitespace adjustments                      (updated)
> 2/7 firewire: comma after last enum item or initializer   (updated)
> 3/7 firewire: fix failure path in ohci_enable_phys_dma    (singled out)
> 4/7 firewire: consistent usage of node_id                 (updated)
> 5/7 firewire: fw-sbp2: remove bogus "emulated" host flag  (as for sbp2)
> 6/7 firewire: fw-sbp2: remove unused macro                (new)
> 7/7 firewire: fw-ohci: remove unnecessary macro           (new)

They're all good, I replied with comments to a couple of them, but
feel free to commit and add a Signed-off from me.

> Can't run-time test because I merely get "fw_core: Unsolicited response"
> when I plug in an SBP-2 device on 2.6.20-rc3 with firewire patches up to
> the build fixes from December (i.e. without the new patches here).
> Hadn't time to investigate yet.

Yeah, I just saw that on a VIA chipset here.  Is that what you're
using, or did you see it on onther controllers?  It should be easy
enough to track down, I'll take a look.

thanks,
Kristian



