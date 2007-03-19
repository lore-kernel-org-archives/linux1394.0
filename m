Message-ID: <59ad55d30703181922r21e2541em735034aedb6e6ff6@mail.gmail.com>
Date: Sun, 18 Mar 2007 22:22:38 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH] firewire: rename CONFIG_FW to CONFIG_FIREWIRE
In-Reply-To: <tkrat.e21d5d5eb202877e@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.e21d5d5eb202877e@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 3/17/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> to avoid confusion with CONFIG_FW_LOADER.

Ah yeah, ok, that's fine.
Thanks,
Kristian

> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>
>  drivers/Makefile          |    2 +-
>  drivers/firewire/Kconfig  |   10 +++++-----
>  drivers/firewire/Makefile |    6 +++---
>  3 files changed, 9 insertions(+), 9 deletions(-)
>
>
> Index: linux/drivers/Makefile
> ===================================================================
> --- linux.orig/drivers/Makefile
> +++ linux/drivers/Makefile
> @@ -36,7 +36,7 @@ obj-$(CONFIG_FC4)             += fc4/
>  obj-$(CONFIG_SCSI)             += scsi/
>  obj-$(CONFIG_ATA)              += ata/
>  obj-$(CONFIG_FUSION)           += message/
> -obj-$(CONFIG_FW)               += firewire/
> +obj-$(CONFIG_FIREWIRE)         += firewire/
>  obj-$(CONFIG_IEEE1394)         += ieee1394/
>  obj-y                          += cdrom/
>  obj-$(CONFIG_MTD)              += mtd/
> Index: linux/drivers/firewire/Kconfig
> ===================================================================
> --- linux.orig/drivers/firewire/Kconfig
> +++ linux/drivers/firewire/Kconfig
> @@ -3,7 +3,7 @@
>  comment "An alternative FireWire stack is available with EXPERIMENTAL=y"
>         depends on EXPERIMENTAL=n
>
> -config FW
> +config FIREWIRE
>         tristate "IEEE 1394 (FireWire) support (JUJU alternative stack, experimental)"
>         depends on EXPERIMENTAL
>         help
> @@ -24,9 +24,9 @@ config FW
>           stack, or the classic stack (the ieee1394 driver, ohci1394 etc.)
>           or both.
>
> -config FW_OHCI
> +config FIREWIRE_OHCI
>         tristate "Support for OHCI FireWire host controllers"
> -       depends on PCI && FW
> +       depends on PCI && FIREWIRE
>         help
>           Enable this driver if you have a FireWire controller based
>           on the OHCI specification.  For all practical purposes, this
> @@ -39,9 +39,9 @@ config FW_OHCI
>           blacklist either ohci1394 or fw-ohci to let hotplug load the desired
>           driver.
>
> -config FW_SBP2
> +config FIREWIRE_SBP2
>         tristate "Support for storage devices (SBP-2 protocol driver)"
> -       depends on FW && SCSI
> +       depends on FIREWIRE && SCSI
>         help
>           This option enables you to use SBP-2 devices connected to a
>           FireWire bus.  SBP-2 devices include storage devices like
> Index: linux/drivers/firewire/Makefile
> ===================================================================
> --- linux.orig/drivers/firewire/Makefile
> +++ linux/drivers/firewire/Makefile
> @@ -5,6 +5,6 @@
>  fw-core-objs := fw-card.o fw-topology.o fw-transaction.o fw-iso.o \
>         fw-device.o fw-device-cdev.o
>
> -obj-$(CONFIG_FW) += fw-core.o
> -obj-$(CONFIG_FW_OHCI) += fw-ohci.o
> -obj-$(CONFIG_FW_SBP2) += fw-sbp2.o
> \ No newline at end of file
> +obj-$(CONFIG_FIREWIRE) += fw-core.o
> +obj-$(CONFIG_FIREWIRE_OHCI) += fw-ohci.o
> +obj-$(CONFIG_FIREWIRE_SBP2) += fw-sbp2.o
>
> --
> Stefan Richter
> -=====-=-=== --== =--=-
> http://arcgraph.de/sr/
>
>



