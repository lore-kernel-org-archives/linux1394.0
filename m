From: Dan Dennedy <dan@dennedy.org>
Subject: Re: [libraw1394 PATCH update] cycle timer read extension for
	libraw1394
Date: Wed, 14 Feb 2007 20:00:36 -0800
References: <45BA5CFD.6070900@joow.be> <45D3A8D0.2090308@s5r6.in-berlin.de>
	<45D3ABCA.50500@s5r6.in-berlin.de>
In-Reply-To: <45D3ABCA.50500@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200702142000.37227.dan@dennedy.org>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>

On Wednesday 14 February 2007 16:39, Stefan Richter wrote:
> > I believe the comment Dan made was partly caused by an error on my part.
> > I forgot to update this:
> >
> >  569 static int state_opened(struct file_info *fi, struct
> > pending_request *req)
> > 570 {
> > 571         if (req->req.type == RAW1394_REQ_INITIALIZE) {
> > 572                 switch (req->req.misc) {
> > 573                 case RAW1394_KERNELAPI_VERSION:
> > 574                 case 3:
> > 575                         fi->state = initialized;
> > 576                         fi->protocol_version = req->req.misc;
> > 577                         req->req.error = RAW1394_ERROR_NONE;
> > 578                         req->req.generation =
> > atomic_read(&internal_generation);
> > 579                         break;
> > 580
> > 581                 default:
> > 582                         req->req.error = RAW1394_ERROR_COMPAT;
> > 583                         req->req.misc = RAW1394_KERNELAPI_VERSION;
> > 584                 }
> >
> > This switch statement should be changed to if (req->req.misc >= 3) OK;
> > else req->req.error = RAW1394_ERROR_COMPAT, req->req.misc =
> > RAW1394_KERNELAPI_VERSION;
> ...
> > Furthermore, looking at this I realize now that raw1394 does *not*
> > communicate the kernel's API version back to libraw1394 if there was
> > *no* error on RAW1394_REQ_INITIALIZE.
>
> Maybe we should simply add
> 			req->req.misc = RAW1394_KERNELAPI_VERSION;
> in the "success" part of the above code and make libraw1394 aware that
> since API 5, raw1394 is returning its own version in .misc?
>
> This means for libraw1394, if it gets back the same API version in .misc
> as it put there, then the kernel has either indeed the same API version
> or version 3 or 4. Interesting. Means that an API 5 libraw1394 probably
> should put a 4 into its request; when it gets back 4 it knows that the
> kernel is on 3 or 4, when it gets 5 or more it knows exactly on what
> version the kernel is.
>
> Or am I completely off track about this code now?

We can come up with scenarios for future versions of libraw1394, but the issue 
I raise is about backwards compatibility. If there is a meaningful failure on 
affected individual functions (EINVAL on missing ioctl), then does it make 
sense to require a newer kernel version? And if we decide this kernel raw1394  
change does not require a new lib version, then why change anything at all  
in this area?
FYI, recent released versions of libraw1394 initialize with v4 and if that 
fails tries v3.



