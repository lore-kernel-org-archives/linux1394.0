Subject: Re: [PATCH 4/4] firewire: add a Firewire/IEEE 1394 driver-api chapter
References: <bc5e5ede-6f22-476d-f6f2-e65e57d995b6@infradead.org>
From: Randy Dunlap <rdunlap@infradead.org>
Message-ID: <5b583ae0-87bc-4443-563d-55a84a7e6d5b@infradead.org>
Date: Mon, 15 Jan 2018 14:32:16 -0800
MIME-Version: 1.0
In-Reply-To: <bc5e5ede-6f22-476d-f6f2-e65e57d995b6@infradead.org>
Content-Language: en-US
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sf.net

On 12/27/2017 02:15 PM, Randy Dunlap wrote:
> From: Randy Dunlap <rdunlap@infradead.org>
> 
> Add a basic Firewire/IEEE 1394 driver API chapter to the Linux
> kernel documentation.
> 
> Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
> Cc:	Stefan Richter <stefanr@s5r6.in-berlin.de>
> Cc:	linux1394-devel@lists.sourceforge.net
> ---

Hi Stefan,

Do I need to resend these 4 patches?
or did you want someone else to merge them?

Thanks.

>  Documentation/driver-api/firewire.rst |   33 ++++++++++++++++++++++++
>  Documentation/driver-api/index.rst    |    1 
>  2 files changed, 34 insertions(+)
> 
> --- /dev/null
> +++ linux-next-20171221/Documentation/driver-api/firewire.rst
> @@ -0,0 +1,33 @@
> +===========================================
> +Firewire (IEEE 1394) driver Interface Guide
> +===========================================
> +
> +Introduction and Overview
> +=========================
> +
> +TBD
> +
> +Firewire char device data structures
> +====================================
> +
> +.. kernel-doc:: include/uapi/linux/firewire-cdev.h
> +    :internal:
> +
> +Firewire device probing and sysfs interfaces
> +============================================
> +
> +.. kernel-doc:: drivers/firewire/core-device.c
> +    :export:
> +
> +Firewire core transaction interfaces
> +====================================
> +
> +.. kernel-doc:: drivers/firewire/core-transaction.c
> +    :export:
> +
> +Firewire Isochronous I/O interfaces
> +===================================
> +
> +.. kernel-doc:: drivers/firewire/core-iso.c
> +   :export:
> +
> --- linux-next-20171221.orig/Documentation/driver-api/index.rst
> +++ linux-next-20171221/Documentation/driver-api/index.rst
> @@ -27,6 +27,7 @@ available subsections can be seen below.
>     iio/index
>     input
>     usb/index
> +   firewire
>     pci
>     spi
>     i2c
> 
> 
> 


-- 
~Randy

