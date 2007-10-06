Message-ID: <4708164A.9090607@s5r6.in-berlin.de>
Date: Sun, 07 Oct 2007 01:12:10 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 7/7] firewire: add a basic VHCI driver.
References: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
	<20071006202357.29219.96001.stgit@gandelf.nowhere.earth>
In-Reply-To: <20071006202357.29219.96001.stgit@gandelf.nowhere.earth>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Yann Dirson <ydirson@altern.org>
Cc: linux1394-devel@lists.sf.net

Yann Dirson wrote:
> +// FIXME: find meaningful values
> +#define VHCI_LINK_SPEED 7			  /* max of 3bit ? */

Should be a 1394a/b compliant speed code, i.e. one of the SCODE_*s from
<linux/firewire-constants.h>.

> +#define VHCI_GUID 0x0DA0BEEF0150DEADll

Alas the OUI part of the GUID will always be a problem, unless you get
yourself one from the IEEE registration authority.  It's cheap. ;-)
http://standards.ieee.org/regauth/faqs.html#q14 and q15

...
> +static int
> +vhci_set_config_rom(struct fw_card *card, u32 *config_rom, size_t length)
> +{
...
> +	spin_lock_irqsave(&vhci->lock, flags);
...
> +	vhci->config_rom = kmalloc (vhci->config_rom_size, GFP_KERNEL);
> +	if (vhci->config_rom == NULL)
> +		return -ENOMEM;
> +	fw_memcpy_to_be32(vhci->config_rom, config_rom,
> +			  vhci->config_rom_size);
> +
> +	spin_unlock_irqrestore(&vhci->lock, flags);

Use GFP_ATOMIC in the allocation, or move the allocation into nonatomic
context.  Also, the spinlock would still be held on return in case of
allocation failure here.

I haven't looked closer on the rest of this patch.
-- 
Stefan Richter
-=====-=-=== =-=- --===
http://arcgraph.de/sr/

