Message-ID: <461D4C2C.3090307@s5r6.in-berlin.de>
Date: Wed, 11 Apr 2007 22:59:24 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/5] Byteswap iso header so all headers are presented
	as be32.
References: <1176243080579-git-send-email-krh@redhat.com>
In-Reply-To: <1176243080579-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
> --- a/drivers/firewire/fw-ohci.c
> +++ b/drivers/firewire/fw-ohci.c
> @@ -1257,7 +1257,13 @@ static int handle_ir_dualbuffer_packet(struct context *context,
>  	p = db + 1;
>  	end = p + header_length;
>  	while (p < end && i + ctx->base.header_size <= PAGE_SIZE) {
> -		memcpy(ctx->header + i, p + 4, ctx->base.header_size);
> +		/* The iso header is byteswapped to little endian by
> +		 * the controller, but the remaining header quadlets
> +		 * are big endian.  We want to present all the headers
> +		 * as big endian, so we have to swap the first
> +		 * quadlet. */
> +		*(u32 *) (ctx->header + i) = __swab32(*(u32 *) (p + 4));

ctx->header and thus ctx->header + i is just a void *, therefore per se
unaligned.  Wouldn't *(u32 *)address require a 4-byte aligned address on
some architectures?  [At least *(u64 *) requires 8-byte alignment on
some architectures.]  If so, do you guarantee that the memory hanging
off ctx->header is always 4-byte aligned?

> +		memcpy(ctx->header + i + 4, p + 8, ctx->base.header_size - 4);
>  		i += ctx->base.header_size;
>  		p += ctx->base.header_size + 4;
>  	}

-- 
Stefan Richter
-=====-=-=== -=-- -=-==
http://arcgraph.de/sr/



