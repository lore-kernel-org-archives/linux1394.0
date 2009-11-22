Message-ID: <4B09B72B.6030204@s5r6.in-berlin.de>
Date: Sun, 22 Nov 2009 23:11:55 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH firewire libraw1394 ffado] make ffado work with the new
	firewire stack
References: <20091119200002.GA15244@redhat.com>
In-Reply-To: <20091119200002.GA15244@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
[...]
> Another more accurately reports the cycle on which
> receive packets were received.  (This one will only affect libraw1394
> when used with older kernels, but I included it because I can't stand
> buggy code.)
> 
> --- libraw1394-2.0.4/src/fw-iso.c.iso	2009-06-09 00:24:19.000000000 -0400
> +++ libraw1394-2.0.4/src/fw-iso.c	2009-11-18 18:09:36.000000000 -0500
[...][in flush_recv_packets]
> @@ -169,7 +184,22 @@
>  	p = interrupt->header;
>  	end = (void *) interrupt->header + interrupt->header_length;
>  	header_has_timestamp = fwhandle->abi_version >= 2;
> -	cycle = interrupt->cycle;
> +	/*
> +	 * This is bogus, but it's the best we can do without accurate
> +	 * timestamps.  Assume that the first packet was received
> +	 * {number of packets} before the cycle recorded in the interrupt
> +	 * event, and that each subsequent packet was received one cycle
> +	 * later.  This also assumes that the interrupt event happened
> +	 * immediately after the last packet was received.
> +	 */
> +	if ( ! header_has_timestamp ) {
> +		cycle = interrupt->cycle;
> +		cycle &= 0x1fff;
> +		cycle += 8000;
> +		cycle -= end - p;
> +	} else
> +		cycle = 0; /* SHUT UP GCC! */
> +
>  	dropped = 0;
>  	d = RAW1394_ISO_OK;
>  
> @@ -182,6 +212,8 @@
>  
>  		if (header_has_timestamp)
>  			cycle = be32_to_cpu(*p++) & 0x1fff;
> +		else
> +			cycle++;
>  
>  		d = fwhandle->iso.recv_handler(handle, fwhandle->iso.tail, len,
>  					     channel, tag, sy, cycle, dropped);

Did you specify extra CFLAGS when you found that the
	} else
		cycle = 0;
is needed?

I've got gcc 4.3.4 here and that one doesn't complain about use of an
uninitialized variable (or whatever).  But I only compiled with default
warning level.
-- 
Stefan Richter
-=====-==--= =-== =-==-
http://arcgraph.de/sr/



