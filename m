Message-ID: <48900C13.8070604@s5r6.in-berlin.de>
Date: Wed, 30 Jul 2008 08:37:07 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: Preserve response data alignment bug when it
	is harmless
References: <1217395274.6092.18.camel@pisces.mit.edu>
In-Reply-To: <1217395274.6092.18.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> +	/* In the case that sizeof(*r) doesn't align with the position of the
> +	 * data, and the read is short, preserve an extra copy of the data
> +	 * to stay compatible with a pre-2.6.27 bug.  Since the bug is harmless
> +	 * for short reads and some apps depended on it, this is both safe
> +	 * and prudent for compatability. */

I'll mangle your patch to conform with
	/*
	 * The kernel's canonical
	 * multiline comment style
	 */

> +	if (sizeof(*r) >= offsetof(struct fw_cdev_event_response, data) +
> +			r->length)
> +		queue_event(client, &response->event, r, sizeof(*r),
> +			    r->data, r->length);
> +	else
> +		queue_event(client, &response->event, r, sizeof(*r) + r->length,
> +			    NULL, 0);
>  }

I wonder, is there any form in which the condition is easier to grasp?

	if (r->length <= sizeof(*r) - offsetof(typeof(*r), data))

perhaps?

Thanks David, good idea and good patch.
-- 
Stefan Richter
-=====-==--- -=== ====-
http://arcgraph.de/sr/



