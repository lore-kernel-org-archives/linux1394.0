Message-ID: <59ad55d30612310933t7cd45073ib2c2beded7a1afac@mail.gmail.com>
Date: Sun, 31 Dec 2006 18:33:15 +0100
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH] firewire: firewire: additional help in Kconfig
In-Reply-To: <tkrat.931f109d0b0bbf76@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.1d394ddee492d535@s5r6.in-berlin.de>
	<tkrat.8152958199151299@s5r6.in-berlin.de>
	<tkrat.29bc7041e05c4df1@s5r6.in-berlin.de>
	<tkrat.b7fadab12b84dbaa@s5r6.in-berlin.de>
	<tkrat.931f109d0b0bbf76@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 12/31/06, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>
> Applies after patch "firewire: typo in Kconfig".
>
>  drivers/firewire/Kconfig |   12 ++++++++----
>  1 files changed, 8 insertions(+), 4 deletions(-)
>
>
> Index: linux/drivers/firewire/Kconfig
> ===================================================================
> --- linux.orig/drivers/firewire/Kconfig 2006-12-31 17:10:05.000000000 +0100
> +++ linux/drivers/firewire/Kconfig      2006-12-31 17:11:45.000000000 +0100
> @@ -16,11 +16,15 @@ config FW
>           is the core support only, you will also need to select a driver for
>           your IEEE 1394 adapter.
>
> -         This is the "JUJU" FireWire stack, an alternative
> -         implementation designed for robustness and simplicity.
> +         To compile this driver as a module, say M here: the module will be
> +         called fw-core.
>
> -         To compile this driver as a module, say M here: the
> -         module will be called fw-core.
> +         This is the "JUJU" FireWire stack, an alternative implementation
> +         designed for robustness and simplicity.  You can build either this
> +         stack, or the classic stack (the ieee1394 driver, ohci1394 etc.)
> +         or both stacks together.  If you build both, you should blacklist
> +         one of ohci1394 or fw-ohci or ensure otherwise that only the
> +         desired driver stack is loaded.

Actually, sbp2 or fw-sbp2 should be blacklisted too, since they use
the same matching structs.  fw-core will try to load sbp2 if it hasn't
been black listed or ieee1394 could try to load fw-sbp2.

Other than that, it looks good to me

Signed-off-by: Kristian Hoegsberg <krh@redhat.com>



