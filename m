Message-ID: <48CB7965.4050409@s5r6.in-berlin.de>
Date: Sat, 13 Sep 2008 10:27:17 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/3] firewire: Move iso header processing to user context
References: <1219726078.9741.20.camel@pisces.mit.edu>
In-Reply-To: <1219726078.9741.20.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> --- a/drivers/firewire/fw-ohci.c
> +++ b/drivers/firewire/fw-ohci.c
> @@ -33,6 +33,7 @@
>  
>  #include <asm/page.h>
>  #include <asm/system.h>
> +#include <asm/uaccess.h>
>  

I will replace this by <linux/uaccess.h>, because checkpatch.pl tells me to.

[...]
> @@ -1760,22 +1810,26 @@ static void copy_iso_headers(struct iso_context *ctx, void *p)
>  	 * as big endian, so we have to swap the first quadlet.
>  	 */
>  	if (ctx->base.header_size > 0)
> -		*(u32 *) (ctx->header + i) = __swab32(*(u32 *) (p + 4));
> +		res |= __put_user(__swab32(*(u32 *) (p + 4)),
> +				(u32 *) (ctx->header + i));
>  	if (ctx->base.header_size > 4)
> -		*(u32 *) (ctx->header + i + 4) = __swab32(*(u32 *) p);
> +		res |= __put_user(__swab32(*(u32 *) p),
> +				(u32 *) (ctx->header + i + 4));

This adds the following sparse warnings:

>> drivers/firewire/fw-ohci.c:1813:10: warning: cast removes address space of expression
>> drivers/firewire/fw-ohci.c:1813:10: warning: incorrect type in argument 1 (different address spaces)
>> drivers/firewire/fw-ohci.c:1813:10:    expected void const volatile [noderef] <asn:1>*<noident>
>> drivers/firewire/fw-ohci.c:1813:10:    got unsigned int [usertype] *<noident>
>> drivers/firewire/fw-ohci.c:1813:10: warning: cast removes address space of expression
>> drivers/firewire/fw-ohci.c:1813:10: warning: cast removes address space of expression
>> drivers/firewire/fw-ohci.c:1813:10: warning: cast removes address space of expression
>> drivers/firewire/fw-ohci.c:1813:10: warning: cast adds address space to expression (<asn:1>)
[...]
>> drivers/firewire/fw-ohci.c:1816:10: warning: cast removes address space of expression
>> drivers/firewire/fw-ohci.c:1816:10: warning: incorrect type in argument 1 (different address spaces)
>> drivers/firewire/fw-ohci.c:1816:10:    expected void const volatile [noderef] <asn:1>*<noident>
>> drivers/firewire/fw-ohci.c:1816:10:    got unsigned int [usertype] *<noident>
>> drivers/firewire/fw-ohci.c:1816:10: warning: cast removes address space of expression
>> drivers/firewire/fw-ohci.c:1816:10: warning: cast removes address space of expression
>> drivers/firewire/fw-ohci.c:1816:10: warning: cast removes address space of expression
>> drivers/firewire/fw-ohci.c:1816:10: warning: cast adds address space to expression (<asn:1>)
[...]

The warnings go away if the target pointer casts are annotated as such:

	if (ctx->base.header_size > 0)
		res |= __put_user(__swab32(*(u32 *) (p + 4)),
				(u32 __user *) (ctx->header + i));
	if (ctx->base.header_size > 4)
		res |= __put_user(__swab32(*(u32 *) p),
				(u32 __user *) (ctx->header + i + 4));

David, is this OK?

With patch 1 and 2 applied, dvgrab 3.1 + libiec61883 v1.1.0 + libraw1394 
v2.0.0 continues to work with a miniDV camcorder + OHCI 1.0 Agere FW323 
on x86-64.

Before the patches, "time dvgrab -d 20s" measures
real	~20.6s
user	~0.1s
sys	~1.6s
(measured on 2.66 GHz Core 2 Duo, with on-demand cpufreq governor 
slowing it down to 1.0 GHz when idle)

After the two patches I get
real	~20.7s
user	~0.1s
sys	~1.7s
However, I did each measurement with two attempts only, so the apparent 
result of 6% increase in CPU utilization may not be accurate.
-- 
Stefan Richter
-=====-==--- =--= -==-=
http://arcgraph.de/sr/



