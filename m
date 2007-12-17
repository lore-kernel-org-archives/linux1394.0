Subject: Re: [PATCH] firewire: fw-ohci: Dynamically allocate buffers for
	DMA descriptors
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <59ad55d30712171231j174a1635q7647ab832a87ce38@mail.gmail.com>
References: <1197665906.27951.26.camel@aries.csail.mit.edu>
	<476463F9.2050902@s5r6.in-berlin.de>
	<1197778578.27414.63.camel@pisces.mit.edu>
	<47652316.1090905@s5r6.in-berlin.de>
	<1197825693.27414.71.camel@pisces.mit.edu>
	<47656CAA.4020804@s5r6.in-berlin.de>
	<1197835464.27414.100.camel@pisces.mit.edu>
	<59ad55d30712171231j174a1635q7647ab832a87ce38@mail.gmail.com>
Date: Mon, 17 Dec 2007 15:44:00 -0500
Message-Id: <1197924240.27127.22.camel@aries.csail.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Mon, 2007-12-17 at 15:31 -0500, Kristian Høgsberg wrote:
> > I do have a patch for this -- however, it's not pretty.  It requires us
> > to parse the headers of every packet that goes by to get its length, and
> > then predict where these "middle" descriptors are and selectively ignore
> > the value of firstResCount and secondResCount there.
> 
> I have to agree that when I worked wrote the code and was knee deep in
> the implementation, the dual buffer mode did seem somewhat
> underspecified.  I hit the problem with spanning three buffers too,
> but I think that we can work around it in a simpler way (I'd still
> like to see your patch though).  What I'm thinking is that we can just
> always set up iso descriptors of a fixed payload size, power of two,
> less than a page size and aligned to that size.  That way, a buffer
> will never cross a page boundary, and we can have at most 2
> dualbuffers involved in one packet.  Unless of course the payload size
> if bigger than a page, in which case we could fallback to
> packet-per-buffer I guess.
> 

I suppose that would work, but since the user provides the payload
buffer, what should we do if they don't provide a buffer that is already
page-aligned?  If the start of the user's buffer is near the end of a
page, we might be forced to use three descriptors for that first packet.

-David




