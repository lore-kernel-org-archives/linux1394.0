Subject: Re: [PATCH 2/3] firewire: Move iso header processing to user context
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <48CB7965.4050409@s5r6.in-berlin.de>
References: <1219726078.9741.20.camel@pisces.mit.edu>
	<48CB7965.4050409@s5r6.in-berlin.de>
Date: Sat, 13 Sep 2008 10:14:31 -0700
Message-Id: <1221326071.3323.6.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Thanks for testing!

On Sat, 2008-09-13 at 10:27 +0200, Stefan Richter wrote:

> The warnings go away if the target pointer casts are annotated as such:
> 
> 	if (ctx->base.header_size > 0)
> 		res |= __put_user(__swab32(*(u32 *) (p + 4)),
> 				(u32 __user *) (ctx->header + i));
> 	if (ctx->base.header_size > 4)
> 		res |= __put_user(__swab32(*(u32 *) p),
> 				(u32 __user *) (ctx->header + i + 4));
> 
> David, is this OK?
> 

Yeah, that looks better.  I wonder why I didn't get the same warnings.

-David




