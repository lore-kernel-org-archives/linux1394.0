Message-ID: <4964FCA5.1040808@s5r6.in-berlin.de>
Date: Wed, 07 Jan 2009 20:04:05 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: Include iso timestamp in headers when
	header_size > 4
References: <1216794220.18969.14.camel@pisces.mit.edu>
In-Reply-To: <1216794220.18969.14.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote on 2008-07-23:
> From: David Moore <dcm@acm.org>
> 
> Previously, when an iso context had header_size > 4, the iso header
> (len/tag/channel/tcode/sy) was passed to userspace followed by quadlets
> stripped from the payload.  This patch changes the behavior:
> header_size = 8 now passes the header quadlet followed by the timestamp
> quadlet.  When header_size > 8, quadlets are stripped from the payload.
> The header_size = 4 case remains identical.
> 
> Since this alters the semantics of the API, the firewire API version
> needs to be bumped concurrently with this change.
> 
> This change also refactors the header copying code slightly to be much
> easier to read.
[...]
> +static void copy_iso_headers (struct iso_context *ctx, void *p)
> +{
> +	int i = ctx->header_length;
> +	if (i + ctx->base.header_size > PAGE_SIZE)
> +		return;
> +
> +	/*
> +	 * The iso header is byteswapped to little endian by
> +	 * the controller, but the remaining header quadlets
> +	 * are big endian.  We want to present all the headers
> +	 * as big endian, so we have to swap the first quadlet.
> +	 */
> +	if (ctx->base.header_size > 0)
> +		*(u32 *) (ctx->header + i) = __swab32(*(u32 *) (p + 4));
> +	if (ctx->base.header_size > 4)
> +		*(u32 *) (ctx->header + i + 4) = __swab32(*(u32 *) p);
> +	if (ctx->base.header_size > 8)
> +		memcpy(ctx->header + i + 8, p + 8, ctx->base.header_size - 8);
> +	ctx->header_length += ctx->base.header_size;
> +}
> +

I wonder, should we clear the high 16 bits of the timestamp quadlet?

	if (ctx->base.header_size > 4)
		*(u32 *) (ctx->header + i + 4) =
		    __swab32(*(u32 *) p) &
		    (__force __u32) cpu_to_be32(0xffff);

OHCI 1.1 10.6.2.1 says that the high 16 bits contain invalid data.
See also my documentation update which I'll post in a few minutes.
-- 
Stefan Richter
-=====-==--= ---= --===
http://arcgraph.de/sr/



