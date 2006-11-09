Subject: Re: old-style isochronous interfaces of raw1394 and ohci1394
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <4551ECE4.2050003@s5r6.in-berlin.de>
References: <4551ECE4.2050003@s5r6.in-berlin.de>
Date: Thu, 09 Nov 2006 00:03:12 -0500
Message-Id: <1163048592.7847.16.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

I'm bringing in the libdc1394-devel mailing list into this discussion...

Yes, libdc1394 currently uses the deprecated ISO functions of raw1394.
It also uses video1394 which is the preferred capture method.  libdc1394
will be released as a new version soon (2.0.0) and this would be an
excellent time for it to stop using the deprecated ISO API.  So I think
it's safe to say that RAW1394_REQ_ISO_SEND and RAW1394_REQ_ISO_LISTEN
can be removed.  I'll let Damien officially confirm that.

Thinking longer term:  Even the "new" raw1394 API for ISO capture is not
perfect because it generally requires an extra copy to assemble the ISO
packets into whatever data stream is being captured (unlike video1394
which uses the DMA program to do the assembly).  Would the linux1394
developers be willing to consider a new API that would allow
construction of the ISO DMA program from user-space?  This would allow
something like video1394 to be implemented purely in user space.  Mac OS
X has such an API which I've used and it is pretty handy.

-David


On Wed, 2006-11-08 at 15:42 +0100, Stefan Richter wrote:
> Quote from linux/Documentation/feature-removal-schedule.txt:
> > What:	raw1394: requests of type RAW1394_REQ_ISO_SEND, RAW1394_REQ_ISO_LISTEN
> > When:	November 2006
> > Why:	Deprecated in favour of the new ioctl-based rawiso interface, which is
> > 	more efficient.  You should really be using libraw1394 for raw1394
> > 	access anyway.
> > Who:	Jody McIntyre <scjody@modernduck.com>
> 
> Questions:
>  - Is it necessary to delay this once more?
>  - If yes, until when? And should it be "Who: Dan Dennedy" then?
>  - Does pcilynx support the rawiso interface?
>  - How do dv1394 and video1394 deal with ohci1394? Are they using
>    rawiso or am I beyond optimistic? In other words, are there
>    possibilities to yank duplicate functionality out of ohci1394?




