Message-ID: <45D3A8D0.2090308@s5r6.in-berlin.de>
Date: Thu, 15 Feb 2007 01:26:56 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [libraw1394 PATCH update] cycle timer read extension for
	libraw1394
References: <45BA5CFD.6070900@joow.be>	<tkrat.3d8a1eb382fd87d0@s5r6.in-berlin.de>	<45CF28B2.1040300@joow.be>	<200702132154.43180.dan@dennedy.org>
	<45D2B701.7020503@joow.be>
In-Reply-To: <45D2B701.7020503@joow.be>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

Pieter Palmers wrote:
> As far as I can understand, nothing changes for older libraries, they 
> just don't know about the new ioctl and don't provide the 
> read_cycle_timer function. But they should still work fine, no?

Alas I'm on the road right now and don't have the libraw1394 sources to
check.

I believe the comment Dan made was partly caused by an error on my part.
I forgot to update this:

 569 static int state_opened(struct file_info *fi, struct
pending_request *req)
570 {
571         if (req->req.type == RAW1394_REQ_INITIALIZE) {
572                 switch (req->req.misc) {
573                 case RAW1394_KERNELAPI_VERSION:
574                 case 3:
575                         fi->state = initialized;
576                         fi->protocol_version = req->req.misc;
577                         req->req.error = RAW1394_ERROR_NONE;
578                         req->req.generation =
atomic_read(&internal_generation);
579                         break;
580
581                 default:
582                         req->req.error = RAW1394_ERROR_COMPAT;
583                         req->req.misc = RAW1394_KERNELAPI_VERSION;
584                 }

This switch statement should be changed to if (req->req.misc >= 3) OK;
else req->req.error = RAW1394_ERROR_COMPAT, req->req.misc =
RAW1394_KERNELAPI_VERSION;

585         } else {
586                 req->req.error = RAW1394_ERROR_STATE_ORDER;
587         }
588
589         req->req.length = 0;
590         queue_complete_req(req);
591         return sizeof(struct raw1394_request);
592 }

Furthermore, looking at this I realize now that raw1394 does *not*
communicate the kernel's API version back to libraw1394 if there was
*no* error on RAW1394_REQ_INITIALIZE. Therefore libraw1394 could not do
what we wanted: To return a more sensible error code if it knows that
the currently running kernel hasn't implemented the cycle timer read ioctl.

Right?

If so, it doesn't make sense to change the API version from 4 to 5.
Which also means the above mentioned switch statement can stay as it is.




