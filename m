Message-ID: <48D7C29C.4010308@s5r6.in-berlin.de>
Date: Mon, 22 Sep 2008 18:06:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] SEND_BROADCAST_REQUEST
References: <20080910153216.GB6358@redhat.com>
In-Reply-To: <20080910153216.GB6358@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> This is simple and straightforward.  The userspace patch to use it is
> similarly simple.
> 
>  drivers/firewire/fw-cdev.c    |   45 ++++++++++++++++++++++++++++++++++++++++++
>  include/linux/firewire-cdev.h |    4 ++-
>  2 files changed, 48 insertions(+), 1 deletion(-)
> 
> Signed-off-by: Jay Fenlason <fenlason@redhat.com>

Thanks Jay.

> --- linux-2.6.26.firewire/include/linux/firewire-cdev.h	2008-07-13 17:51:29.000000000 -0400
> +++ linux-send-broadcast/include/linux/firewire-cdev.h	2008-09-09 17:16:20.000000000 -0400
> @@ -179,12 +179,14 @@ union fw_cdev_event {
>  #define FW_CDEV_IOC_START_ISO		_IOW('#', 0x0a, struct fw_cdev_start_iso)
>  #define FW_CDEV_IOC_STOP_ISO		_IOW('#', 0x0b, struct fw_cdev_stop_iso)

I would add:

   +/* added in 2.6.24 */
>  #define FW_CDEV_IOC_GET_CYCLE_TIMER	_IOR('#', 0x0c, struct fw_cdev_get_cycle_timer)
   +/* added in 2.6.28 */
> +#define FW_CDEV_IOC_SEND_BROADCAST_REQUEST	_IOW('#', 0x0d, struct fw_cdev_send_request)
>  
>  /* FW_CDEV_VERSION History
>   *
>   * 1	Feb 18, 2007:  Initial version.
> + * 2	Sep 9, 2008:	Added SEND_BROADCAST_REQUEST
>   */
> -#define FW_CDEV_VERSION		1
> +#define FW_CDEV_VERSION		2
>  
>  /**
>   * struct fw_cdev_get_info - General purpose information ioctl

The FW_CDEV_VERSION increment is not really necessary if only ioctls are 
added.  It would help a bit at runtime to figure out the reason why the 
kernel says -EINVAL when it gets SEND_BROADCAST_REQUEST.  (I.e. was an 
argument wrong, or is the entire ioctl unsupported by the running 
kernel?)  However, this is not critical information.

Anyway.  If we add the broadcast request ioctl in the same kernel 
release as David's OHCI timestamp change, then there will be a version 
increment anyway.


> --- linux-2.6.26.firewire/drivers/firewire/fw-cdev.c	2008-09-09 11:58:16.000000000 -0400
> +++ linux-send-broadcast/drivers/firewire/fw-cdev.c	2008-09-09 17:14:28.000000000 -0400
> @@ -871,6 +871,50 @@ static int ioctl_get_cycle_timer(struct 
>  	return 0;
>  }
>  
> +static int
> +ioctl_send_broadcast_request(struct client *client, void *buffer)
> +{
> +	struct fw_device *device = client->device;
> +	struct fw_cdev_send_request *request = buffer;
> +	struct response *response;
> +
> +	/* What is the biggest size we'll accept, really? */

It could be the minimum of
   - the speed-dependent payload size limit (e.g. 512 bytes at S100,
     see IEEE 1394a clause 6.2.2.3 and IEEE 1394b clause 16.3.1.1),
   - the card's limit (e.g. 1024 bytes for many CardBus cards),
   - bus_info_block.max_rec of each node with active link layer.
Another question is to which extent the kernel needs to check this.

> +	if (request->length > 4096)
> +		return -EINVAL;
> +
> +	response = kmalloc(sizeof(*response) + request->length, GFP_KERNEL);
> +	if (response == NULL)
> +		return -ENOMEM;
> +
> +	response->client = client;
> +	response->response.length = request->length;
> +	response->response.closure = request->closure;
> +
> +	if (request->data &&
> +	    copy_from_user(response->response.data,
> +			   u64_to_uptr(request->data), request->length)) {
> +		kfree(response);
> +		return -EFAULT;
> +	}
> +
> +	response->resource.release = release_transaction;
> +	add_client_resource(client, &response->resource);
> +
> +	fw_send_request(device->card, &response->transaction,
> +			request->tcode & 0x1f,

The only valid tcodes are 0 and 1 (quadlet write request and block write 
request) BTW.  Perhaps we should test this too.

> +			LOCAL_BUS|0x3F,
> +			request->generation,
> +			device->max_speed,

This is wrong.  It needs to be S100 or the minimum of all device speeds 
on this bus.  S100 would be most straightforward and certainly 
sufficient, since broadcast write requests are typically used 
infrequently and for comparably small registers.

> +			request->offset,
> +			response->response.data, request->length,
> +			complete_transaction, response);
> +
> +	if (request->data)
> +		return sizeof(request) + request->length;
> +	else
> +		return sizeof(request);
> +}
> +
>  static int (* const ioctl_handlers[])(struct client *client, void *buffer) = {
>  	ioctl_get_info,
>  	ioctl_send_request,
> @@ -885,6 +929,7 @@ static int (* const ioctl_handlers[])(st
>  	ioctl_start_iso,
>  	ioctl_stop_iso,
>  	ioctl_get_cycle_timer,
> +	ioctl_send_broadcast_request,
>  };
>  
>  static int

Did you test that fw-ohci's handle_at_packet() catches an ACK_COMPLETE 
event when the request hit the wire and that fw-transaction.c and 
fw-cdev.c properly complete the transaction?  (There is no response 
received event in a broadcast transaction, of course.)  If yes, I would 
commit this
   - without FW_CDEV_VERSION increment,
   - with S100 speed limit and 512 bytes payload limit
if you don't mind.
-- 
Stefan Richter
-=====-==--- =--= =-==-
http://arcgraph.de/sr/



