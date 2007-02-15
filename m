Message-ID: <45D3ABCA.50500@s5r6.in-berlin.de>
Date: Thu, 15 Feb 2007 01:39:38 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [libraw1394 PATCH update] cycle timer read extension for
	libraw1394
References: <45BA5CFD.6070900@joow.be>	<tkrat.3d8a1eb382fd87d0@s5r6.in-berlin.de>	<45CF28B2.1040300@joow.be>	<200702132154.43180.dan@dennedy.org>
	<45D2B701.7020503@joow.be> <45D3A8D0.2090308@s5r6.in-berlin.de>
In-Reply-To: <45D3A8D0.2090308@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>

> I believe the comment Dan made was partly caused by an error on my part.
> I forgot to update this:
> 
>  569 static int state_opened(struct file_info *fi, struct
> pending_request *req)
> 570 {
> 571         if (req->req.type == RAW1394_REQ_INITIALIZE) {
> 572                 switch (req->req.misc) {
> 573                 case RAW1394_KERNELAPI_VERSION:
> 574                 case 3:
> 575                         fi->state = initialized;
> 576                         fi->protocol_version = req->req.misc;
> 577                         req->req.error = RAW1394_ERROR_NONE;
> 578                         req->req.generation =
> atomic_read(&internal_generation);
> 579                         break;
> 580
> 581                 default:
> 582                         req->req.error = RAW1394_ERROR_COMPAT;
> 583                         req->req.misc = RAW1394_KERNELAPI_VERSION;
> 584                 }
> 
> This switch statement should be changed to if (req->req.misc >= 3) OK;
> else req->req.error = RAW1394_ERROR_COMPAT, req->req.misc =
> RAW1394_KERNELAPI_VERSION;
...
> Furthermore, looking at this I realize now that raw1394 does *not*
> communicate the kernel's API version back to libraw1394 if there was
> *no* error on RAW1394_REQ_INITIALIZE.

Maybe we should simply add
			req->req.misc = RAW1394_KERNELAPI_VERSION;
in the "success" part of the above code and make libraw1394 aware that
since API 5, raw1394 is returning its own version in .misc?

This means for libraw1394, if it gets back the same API version in .misc
as it put there, then the kernel has either indeed the same API version
or version 3 or 4. Interesting. Means that an API 5 libraw1394 probably
should put a 4 into its request; when it gets back 4 it knows that the
kernel is on 3 or 4, when it gets 5 or more it knows exactly on what
version the kernel is.

Or am I completely off track about this code now?




