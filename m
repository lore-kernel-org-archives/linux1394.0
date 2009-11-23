Message-ID: <4B0A5484.5010809@s5r6.in-berlin.de>
Date: Mon, 23 Nov 2009 10:23:16 +0100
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
> --- libraw1394-2.0.4/src/fw-iso.c.iso	2009-06-09 00:24:19.000000000 -0400
> +++ libraw1394-2.0.4/src/fw-iso.c	2009-11-18 18:09:36.000000000 -0500
...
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

end - p needs to be divided by 4:

		cycle -= interrupt->header_length / 4;

> @@ -182,6 +212,8 @@
>  
>  		if (header_has_timestamp)
>  			cycle = be32_to_cpu(*p++) & 0x1fff;
> +		else
> +			cycle++;

And here, the counter needs to be wrapped...

		else {
			cycle++;
			if (cycle > 8000)
				cycle -= 8000;
		}

>  		d = fwhandle->iso.recv_handler(handle, fwhandle->iso.tail, len,
>  					     channel, tag, sy, cycle, dropped);

...in order to mimic rawiso ABI's behaviour.
-- 
Stefan Richter
-=====-==--= =-== =-===
http://arcgraph.de/sr/



