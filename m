Message-ID: <4AF1F644.8020504@s5r6.in-berlin.de>
Date: Wed, 04 Nov 2009 22:46:44 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] libraw1394: make ffado test programs run under juju
References: <20091104211103.GA8997@redhat.com>
In-Reply-To: <20091104211103.GA8997@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> --- libraw1394-2.0.4/src/fw-iso.c.iso	2009-06-09 00:24:19.000000000 -0400
> +++ libraw1394-2.0.4/src/fw-iso.c	2009-11-04 15:58:55.000000000 -0500
> @@ -110,7 +110,6 @@ int fw_iso_xmit_start(raw1394handle_t ha
>  			   int prebuffer_packets)
>  {
>  	fw_handle_t fwhandle = handle->mode.fw;
> -	struct fw_cdev_start_iso start_iso;
>  	int retval;
>  
>  	if (prebuffer_packets == -1)
> @@ -121,7 +120,14 @@ int fw_iso_xmit_start(raw1394handle_t ha
>  
>  	queue_xmit_packets(handle, prebuffer_packets);
>  
> +	retval = queue_xmit_packets(handle, fwhandle->iso.buf_packets);
> +
> +	if (retval)
> +		return -1;
> +
>  	if (fwhandle->iso.prebuffer <= fwhandle->iso.packet_count) {
> +		struct fw_cdev_start_iso start_iso;
> +
>  		start_iso.cycle  = start_on_cycle;
>  		start_iso.handle = 0;
>  

Isn't the queue_xmit_packets(handle, prebuffer_packets) superfluous then?

And the iso.prebuffer <= iso.packet_count expression should always be
true after this change... theoretically.  %-|

Anyway; I still wonder why the sequence
  - queue nothing yet
  - ioctl(...START_ISO...)
  - queue something
doesn't work.  It's supposed to work AFAIU.

> @@ -131,12 +137,7 @@ int fw_iso_xmit_start(raw1394handle_t ha
>  			return retval;
>  	}
>  
> -	retval = queue_xmit_packets(handle, fwhandle->iso.buf_packets);
> -
> -	if (retval)
> -		return -1;
> -	else
> -		fwhandle->iso.state = ISO_ACTIVE;
> +	fwhandle->iso.state = ISO_ACTIVE;
>  
>  	return 0;
>  }
> @@ -392,8 +393,10 @@ iso_init(fw_handle_t handle, int type,
>  	}
>  
>  	handle->iso.type = type;
> +	if (irq_interval == 0) /* really interrupt for each packet */
> +		irq_interval = 1;
>  	if (irq_interval < 0)
> -		handle->iso.irq_interval = 256;
> +		handle->iso.irq_interval = buf_packets / 4;
>  	else
>  		handle->iso.irq_interval = irq_interval;
>  	handle->iso.xmit_handler = xmit_handler;

Maybe reorder it?

	if (irq_interval < 0) /* ieee1394 rawiso default */
		irq_interval = buf_packets / 4;
	
	if (irq_interval == 0) /* really interrupt for each packet */
		irq_interval = 1;

	handle->iso.irq_interval = irq_interval;

It seems unlikely that anybody calls this with buf_packets <= 3, but
what do I know?  The rest of libraw1394 fw-iso.c definitely relies on
irq_interval != 0.
-- 
Stefan Richter
-=====-==--= =-== --=--
http://arcgraph.de/sr/



