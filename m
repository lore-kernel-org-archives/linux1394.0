Message-ID: <59ad55d30701221319o5981a3e2y33193086e2068e4f@mail.gmail.com>
Date: Mon, 22 Jan 2007 16:19:07 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH 7/7] firewire: fw-ohci: remove unnecessary macro
In-Reply-To: <tkrat.b7cedd2eb491b678@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.f8892943ba94d712@s5r6.in-berlin.de>
	<tkrat.b7cedd2eb491b678@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 1/21/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> Cleans up after patch "Add PCI class ID for firewire OHCI controllers".

Nice, thanks.

> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
> Index: linux/drivers/firewire/fw-ohci.c
> ===================================================================
> --- linux.orig/drivers/firewire/fw-ohci.c       2007-01-21 20:08:27.000000000 +0100
> +++ linux/drivers/firewire/fw-ohci.c    2007-01-21 20:16:02.000000000 +0100
> @@ -23,6 +23,7 @@
>  #include <linux/init.h>
>  #include <linux/interrupt.h>
>  #include <linux/pci.h>
> +#include <linux/pci_ids.h>

This is pulled in by linux/pci.h, though.

Kristian



