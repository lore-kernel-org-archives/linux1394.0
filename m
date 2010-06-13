Message-ID: <4C14B9F6.6000106@s5r6.in-berlin.de>
Date: Sun, 13 Jun 2010 12:59:02 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/3] firewire: cdev: allow destroying the iso context
References: <20100511161302.GB11700@redhat.com>	<4BE99E10.9090203@s5r6.in-berlin.de>
	<20100511190400.GA17282@redhat.com> <4BEA5C30.5030202@ladisch.de>
	<4BEA6266.7060105@s5r6.in-berlin.de>
	<4BF10F08.20204@ladisch.de> <4BF10F53.5060707@ladisch.de>
In-Reply-To: <4BF10F53.5060707@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Clemens Ladisch wrote on 2010-05-17:
> Add an ioctl to allow freeing the iso context even before the device
> file is closed.
> 
> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> ---
>  include/linux/firewire-cdev.h |    9 ++++++---
>  drivers/firewire/core-cdev.c  |   15 +++++++++++++++
>  2 files changed, 21 insertions(+), 3 deletions(-)
> 
> --- a/include/linux/firewire-cdev.h
> +++ b/include/linux/firewire-cdev.h
> @@ -256,6 +256,9 @@ union fw_cdev_event {
>  /* available since kernel version 2.6.34 */
>  #define FW_CDEV_IOC_GET_CYCLE_TIMER2   _IOWR('#', 0x14, struct fw_cdev_get_cycle_timer2)
>  
> +/* available since kernel version TBD */
> +#define FW_CDEV_IOC_DESTROY_ISO_CONTEXT _IOW('#', 0x15, struct fw_cdev_deallocate)
> +
>  /*
>   * FW_CDEV_VERSION History
>   *  1  (2.6.22)  - initial version
> @@ -364,9 +367,9 @@ struct fw_cdev_allocate {
>  };
>  
>  /**
> - * struct fw_cdev_deallocate - Free a CSR address range or isochronous resource
> - * @handle:	Handle to the address range or iso resource, as returned by the
> - *		kernel when the range or resource was allocated
> + * struct fw_cdev_deallocate - Free an allocated object
> + * @handle:	Handle to the address range, iso resource, or iso context, as
> + *		returned by the kernel when the object was allocated.
>   */
>  struct fw_cdev_deallocate {
>  	__u32 handle;
> --- a/drivers/firewire/core-cdev.c
> +++ b/drivers/firewire/core-cdev.c
> @@ -900,6 +900,20 @@ static int ioctl_create_iso_context(stru
>  	return 0;
>  }
>  
> +static int ioctl_destroy_iso_context(struct client *client,
> +				     union ioctl_arg *arg)
> +{
> +	struct fw_cdev_deallocate *a = &arg->deallocate;
> +
> +	if (a->handle != 0 || !client->iso_context)
> +		return -EINVAL;
> +
> +	fw_iso_context_destroy(client->iso_context);
> +	client->iso_context = NULL;
> +
> +	return 0;
> +}
> +
>  /* Macros for decoding the iso packet control header. */
>  #define GET_PAYLOAD_LENGTH(v)	((v) & 0xffff)
>  #define GET_INTERRUPT(v)	(((v) >> 16) & 0x01)
> @@ -1345,6 +1359,7 @@ static int (* const ioctl_handlers[])(st
>  	ioctl_send_broadcast_request,
>  	ioctl_send_stream_packet,
>  	ioctl_get_cycle_timer2,
> +	ioctl_destroy_iso_context,
>  };
>  
>  static int dispatch_ioctl(struct client *client,

There are various race conditions here between ioctl_create_iso_context,
ioctl_destroy_iso_context, ioctl_start/stop_iso, ioctl_queue_iso (but
luckily not with iso_callback and fw_device_op_read).

But:

  - Before this patch, there is already a race between
    ioctl_create_iso_context itself.  This race could be easily fixed
    in the existing implementation though.
    [There is also a theoretical race between ioctl_create_iso_context
    and the afore-mentioned ioctls if the compiler reorders
    client->iso_context = context; but this race can be fixed
    very easily too.]

  - AFAICS the patch 2/3 "firewire: cdev: allow multiple iso contexts"
    fixes above mentioned race conditions.
-- 
Stefan Richter
-=====-==-=- -==- -==-=
http://arcgraph.de/sr/



