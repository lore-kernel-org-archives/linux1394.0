Subject: Re: [PATCH 5/5] documentation: firewire: add introduction/overview
 text
References: <72fb42c0-82c5-4151-33d2-3cc079c80fdf@infradead.org>
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Message-ID: <cf0a00b4-a878-e65c-54cb-33154578c08c@sakamocchi.jp>
Date: Thu, 22 Feb 2018 11:08:04 +0900
MIME-Version: 1.0
In-Reply-To: <72fb42c0-82c5-4151-33d2-3cc079c80fdf@infradead.org>
Content-Language: en-US
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Randy Dunlap <rdunlap@infradead.org>, linux1394-devel@lists.sf.net, Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>

Hi,

On Feb 22 2018 10:08, Randy Dunlap wrote:
> From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
> 
> Replace the Introduction section's TBD with some useful overview text.
> 
> Acked-by: Randy Dunlap <rdunlap@infradead.org>
> Tested-by: Randy Dunlap <rdunlap@infradead.org>

- Not-yet-Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
+ Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>

> Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
> ---
>   Documentation/driver-api/firewire.rst |   18 +++++++++++++++++-
>   1 file changed, 17 insertions(+), 1 deletion(-)
> 
> --- linux-next-20180220.orig/Documentation/driver-api/firewire.rst
> +++ linux-next-20180220/Documentation/driver-api/firewire.rst
> @@ -5,17 +5,33 @@ Firewire (IEEE 1394) driver Interface Gu
>   Introduction and Overview
>   =========================
>   
> -TBD
> +The Linux FireWire subsystem adds some interfaces into the Linux system
> +to use/maintain any resource on the IEEE 1394 bus.
> +
> +The main purpose of these interfaces is to access address space on each node
> +on the IEEE 1394 bus by ISO/IEC 13213 (IEEE 1212) procedure, and to control
> +isochronous resources on the bus by IEEE 1394 procedure.
> +
> +Two types of interfaces are added, according to consumers of the interface. A
> +set of userspace interfaces is available via `firewire character devices`. A set
> +of kernel interfaces is available via exported symbols in the `firewire-core`
> +module.
>   
>   Firewire char device data structures
>   ====================================
>   
> +.. include:: /ABI/stable/firewire-cdev
> +    :literal:
> +
>   .. kernel-doc:: include/uapi/linux/firewire-cdev.h
>       :internal:
>   
>   Firewire device probing and sysfs interfaces
>   ============================================
>   
> +.. include:: /ABI/stable/sysfs-bus-firewire
> +    :literal:
> +
>   .. kernel-doc:: drivers/firewire/core-device.c
>       :export:

Thanks

Takashi Sakamoto

