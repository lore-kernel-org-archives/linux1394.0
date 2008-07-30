Subject: Re: [PATCH] firewire: Preserve response data alignment bug when it
	is harmless
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <48900C13.8070604@s5r6.in-berlin.de>
References: <1217395274.6092.18.camel@pisces.mit.edu>
	<48900C13.8070604@s5r6.in-berlin.de>
Date: Tue, 29 Jul 2008 23:46:25 -0700
Message-Id: <1217400385.6092.22.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 2008-07-30 at 08:37 +0200, Stefan Richter wrote:

> I'll mangle your patch to conform with
> 	/*
> 	 * The kernel's canonical
> 	 * multiline comment style
> 	 */
> 

Oops, sorry -- please mangle.

> > +	if (sizeof(*r) >= offsetof(struct fw_cdev_event_response, data) +
> > +			r->length)
>
> I wonder, is there any form in which the condition is easier to grasp?
> 
> 	if (r->length <= sizeof(*r) - offsetof(typeof(*r), data))
> 

Yes, I agree, that's easier to read.

-David




