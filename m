From: Dan Dennedy <dan@dennedy.org>
Subject: Re: old-style isochronous interfaces of raw1394 and ohci1394
Date: Thu, 9 Nov 2006 22:27:25 -0700
References: <4551ECE4.2050003@s5r6.in-berlin.de>
	<1163048592.7847.16.camel@pisces.mit.edu>
In-Reply-To: <1163048592.7847.16.camel@pisces.mit.edu>
MIME-Version: 1.0
Message-Id: <200611092127.25974.dan@dennedy.org>
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@mit.edu>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

On Wednesday 08 November 2006 21:03, David Moore wrote:
> Yes, libdc1394 currently uses the deprecated ISO functions of raw1394.
> It also uses video1394 which is the preferred capture method.  libdc1394
> will be released as a new version soon (2.0.0) and this would be an
> excellent time for it to stop using the deprecated ISO API.  So I think
> it's safe to say that RAW1394_REQ_ISO_SEND and RAW1394_REQ_ISO_LISTEN
> can be removed.  I'll let Damien officially confirm that.

I second the nomination for libdc1394 to remove the non-dma capture functions. 
(I used to help with libdc1394 and coriander, so my motion is not entirely 
biased towards this feature removal.)

> Even the "new" raw1394 API for ISO capture is not
> perfect because it generally requires an extra copy to assemble the ISO
> packets into whatever data stream is being captured (unlike video1394
> which uses the DMA program to do the assembly).

IEC 61883 Common Isochronous Protocol streams (e.g. DV and MPEG2-TS) that 
include empty packets or vary packet size often in a non-deterministic 
pattern still require this copying when using video1394 because the logic can 
not be handled in OHCI DMA descriptors alone.

> Would the linux1394
> developers be willing to consider a new API that would allow
> construction of the ISO DMA program from user-space?  This would allow
> something like video1394 to be implemented purely in user space.  Mac OS
> X has such an API which I've used and it is pretty handy.

Since even this API is not "perfect," I do not think we want more to maintain. 
video1394 works well for this application even though it is OHCI specific and 
does not integrate well with the rest of the stack. OTOH, if a submission 
happens to be generic while extending raw1394 (preferably backwards 
compatible) and can deprecate video1394, then I am all for it!

> On Wed, 2006-11-08 at 15:42 +0100, Stefan Richter wrote:
> > Quote from linux/Documentation/feature-removal-schedule.txt:
> > > What:	raw1394: requests of type RAW1394_REQ_ISO_SEND,
> > > RAW1394_REQ_ISO_LISTEN When:	November 2006
> > > Why:	Deprecated in favour of the new ioctl-based rawiso interface,
> > > which is more efficient.  You should really be using libraw1394 for
> > > raw1394 access anyway.
> > > Who:	Jody McIntyre <scjody@modernduck.com>
> >
> > Questions:
> >  - Is it necessary to delay this once more?
> >  - If yes, until when? And should it be "Who: Dan Dennedy" then?

OK, but I have a personal committment and heavy drive to release Kino 1.0 by 
end of year and that hopefully includes completing my outstanding raw1394 
security sandbox patch. So, I will not get around to it until January, 2007.

> >  - Does pcilynx support the rawiso interface?

Casually, in theory, but not yet implemented.

> >  - How do dv1394 and video1394 deal with ohci1394? Are they using
> >    rawiso or am I beyond optimistic? In other words, are there
> >    possibilities to yank duplicate functionality out of ohci1394?

dv1394 is not using rawiso, and it is not interesting to port it. dv1394 
should be added to feature-removal-schedule.



