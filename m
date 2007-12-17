Message-ID: <59ad55d30712171231j174a1635q7647ab832a87ce38@mail.gmail.com>
Date: Mon, 17 Dec 2007 15:31:48 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH] firewire: fw-ohci: Dynamically allocate buffers for DMA
	descriptors
In-Reply-To: <1197835464.27414.100.camel@pisces.mit.edu>
MIME-Version: 1.0
References: <1197665906.27951.26.camel@aries.csail.mit.edu>
	<476463F9.2050902@s5r6.in-berlin.de>
	<1197778578.27414.63.camel@pisces.mit.edu>
	<47652316.1090905@s5r6.in-berlin.de>
	<1197825693.27414.71.camel@pisces.mit.edu>
	<47656CAA.4020804@s5r6.in-berlin.de>
	<1197835464.27414.100.camel@pisces.mit.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@mit.edu>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Dec 16, 2007 3:04 PM, David Moore <dcm@mit.edu> wrote:
> On Sun, 2007-12-16 at 19:21 +0100, Stefan Richter wrote:
> > David Moore wrote:
> > > I think I know what the problems are here.  For your non-working OHCI
> > > 1.1 controller, could you comment out this line near line 69 of
> > > dc1394/juju/capture.c and see if it makes it work:
> > >
> > >     f->packets[0].control |= FW_CDEV_ISO_SKIP;
> >
> > Yes, this makes coriander work with VT6307/OHCI-1.1 and, according to a
> > quick test, doesn't affect the already working TSB82AA2.
>
> Okay, good, that confirms my suspicion.  I'll describe the problem:
>
> The OHCI 1.1 spec does not describe what happens in the case where a
> single packet straddles 3 or more dual-buffer descriptors.
> Specifically, should firstResCount and secondResCount be updated for the
> "middle" descriptors or only for the first and last?
>
> It seems that some controllers update the middle descriptors and some
> don't.  I don't blame them, considering that it's unspecified in the
> spec.  For buffer-fill descriptors, it is documented that the middle
> descriptor should _not_ be updated, so it's reasonable for some
> controllers to take this route.
>
> The problem is that the code currently assumes (in
> handle_ir_dualbuffer_packet) that firstResCount and secondResCount of
> the middle descriptor are always updated.  This problem is typically
> manifested when "sync" is enabled because only then do we have a
> situation where a single packet can straddle three descriptors.
>
> I do have a patch for this -- however, it's not pretty.  It requires us
> to parse the headers of every packet that goes by to get its length, and
> then predict where these "middle" descriptors are and selectively ignore
> the value of firstResCount and secondResCount there.

I have to agree that when I worked wrote the code and was knee deep in
the implementation, the dual buffer mode did seem somewhat
underspecified.  I hit the problem with spanning three buffers too,
but I think that we can work around it in a simpler way (I'd still
like to see your patch though).  What I'm thinking is that we can just
always set up iso descriptors of a fixed payload size, power of two,
less than a page size and aligned to that size.  That way, a buffer
will never cross a page boundary, and we can have at most 2
dualbuffers involved in one packet.  Unless of course the payload size
if bigger than a page, in which case we could fallback to
packet-per-buffer I guess.

I agree, dual buffer is quirky, but it's worth it for IEC61883 applications.
cheers,
Kristian



