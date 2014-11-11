Date: Tue, 11 Nov 2014 01:03:40 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] drivers/firewire: fix use/leak of uninitialized stack
	memory in dispatch_ioctl()
Message-ID: <20141111010340.3329bbd7@kant>
In-Reply-To: <55D28623-C1C7-47D2-9638-0B8FD0733C48@stanford.edu>
References: <55D28623-C1C7-47D2-9638-0B8FD0733C48@stanford.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Ramos <daramos@stanford.edu>
Cc: linux1394-devel@lists.sourceforge.net

On Nov 10 David Ramos wrote:
> This patch fixes an uninitialized memory use/leak bug discovered
> by our UC-KLEE tool in the 3.16.3 kernel.

There is uninitialized memory use, but no leak.

[...]
> If a user carefully crafts an ioctl command such that _IOC_DIR(cmd)
> == 0, 'buffer' is left uninitialized. Each of the ioctl_handlers then
> accesses the pre-existing stack values, which will cause unpredictable
> behavior.

Not all (but indeed almost all) ioctl handlers will use uninitialized
memory in that case.  The damage should be marginal though, because all of
these handlers must implement sufficient arguments checking anyway.

> This patch checks for an invalid cmd and rejects it with -ENOTTY.

This is not exactly what your patch does.  Rather...

> --- a/drivers/firewire/core-cdev.c
> +++ b/drivers/firewire/core-cdev.c
> @@ -1632,7 +1632,8 @@ static int dispatch_ioctl(struct client *client,
>  	if (fw_device_is_shutdown(client->device))
>  		return -ENODEV;
>  
> -	if (_IOC_TYPE(cmd) != '#' ||
> +	if (_IOC_DIR(cmd) == _IOC_NONE ||
> +	    _IOC_TYPE(cmd) != '#' ||
>  	    _IOC_NR(cmd) >= ARRAY_SIZE(ioctl_handlers) ||
>  	    _IOC_SIZE(cmd) > sizeof(buffer))
>  		return -ENOTTY;

...it quits *all* _IOC_NONE ioctls with -ENOTTY, not just invalid ones.
If you have a look at the ABI definition in
include/uapi/linux/firewire-cdev.h, you will notice that this approach is
insufficient.
-- 
Stefan Richter
-=====-====- =-== -=-==
http://arcgraph.de/sr/



