Message-ID: <482D2C72.4090707@s5r6.in-berlin.de>
Date: Fri, 16 May 2008 08:40:50 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] try #1: prevent userspace from accessing shut down devices
References: <20080515220457.GA3582@redhat.com>
In-Reply-To: <20080515220457.GA3582@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> --- linux-2.6.25/drivers/firewire/fw-cdev.c.orig	2008-05-15 17:46:26.000000000 -0400
> +++ linux-2.6.25/drivers/firewire/fw-cdev.c	2008-05-15 17:49:17.000000000 -0400
> @@ -113,6 +113,8 @@ static int fw_device_op_open(struct inod
>  	if (device == NULL)
>  		return -ENODEV;
>  
> +	if (fw_device_is_shutdown(device))
> +		return -ENXIO;
>  	client = kzalloc(sizeof(*client), GFP_KERNEL);
>  	if (client == NULL) {
>  		fw_device_put(device);

There is a reference leaking here.

Do we need this hunk anyway?  There is only a small time window between 
when the core sets shutdown device state and when it removes it from the 
IDR tree.

Also, you should return ENODEV.  That's what the if () right above your 
addition does if a device is opened whose character device file still 
exists for whatever reason but whose fw_device is already unregistered 
with fw_core's idr tree.  And read() returns ENODEV too if a device is 
gone and no events are pending anymore.

Plus, ENODEV = "No such device" is more precise than ENXIO = "No such 
device or address".

> @@ -894,6 +896,8 @@ fw_device_op_ioctl(struct file *file,
>  {
>  	struct client *client = file->private_data;
>  
> +	if (fw_device_is_shutdown(client->device))
> +		return -ENXIO;
>  	return dispatch_ioctl(client, cmd, (void __user *) arg);
>  }
>  

I suggest ENODEV.

Also, krh always leaves a blank line before the return, hence you should 
do so too.

> @@ -904,6 +908,8 @@ fw_device_op_compat_ioctl(struct file *f
>  {
>  	struct client *client = file->private_data;
>  
> +	if (fw_device_is_shutdown(client->device))
> +		return -ENXIO;
>  	return dispatch_ioctl(client, cmd, compat_ptr(arg));
>  }
>  #endif

Ditto.

> @@ -915,6 +921,8 @@ static int fw_device_op_mmap(struct file
>  	unsigned long size;
>  	int page_count, retval;
>  
> +	if (fw_device_is_shutdown(client->device))
> +		return -ENXIO;
>  	/* FIXME: We could support multiple buffers, but we don't. */
>  	if (client->buffer.pages != NULL)
>  		return -EBUSY;
> 

Ditto.
-- 
Stefan Richter
-=====-==--- -=-= =----
http://arcgraph.de/sr/



