Subject: Re: New ISO xmit/recv API
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20021119200604.A31692@morpheus>
References: <20020827003337.A6518@morpheus>
	<1037753386.5309.353.camel@stevek>  <20021119200604.A31692@morpheus>
Message-Id: <1037756627.5306.367.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 19 17:45:02 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Tue, 2002-11-19 at 17:06, Dan Maas wrote:
> Hi Steve, thanks for getting in touch.
> 
> > I'm looking at the ISO receive from the from the perspective or
> > receiving asynchronous streams.  For anyone not familiar with async.
> > streams, they are packets with an iso packet format that get transmitted
> > by the async. logic of the link layer chip and received by the iso logic
> > in the link layer chip.  Async. streams can be quite sporadic.  Given
> > that, does your ISO API allow for something like the OHCI chip's
> > packet-per-buffer mode?  Is it just as simple as setting the
> > irq_interval to 1 when initializing for receive?
> 
> I don't know anything about async streams... From your description it
> sounds like they might work, as long as the receiver works the same
> way as regular ISO streams. rawiso does use packet-per-buffer mode,
> and it assumes that one ISO cycle == one packet. I'm not sure how this
> affects async.

I'll take a closer look how rawiso works as packet-per-buffer mode is
exactly what I want.

> 
> > Also, can multiple users share receiving a single channel?  Again,
> > this is something that would probably apply more to async. stream
> > data rather than normal ISO data.
> 
> There is nothing in the API to prevent this, although I'm not sure the
> OHCI hardware will let you receive one channel on more than one DMA
> context at once. (I do not plan to add software demultiplexing for
> multiple channels)

My understanding of the OHCI hardware is that you cannot receive the
same channel on 2 different contexts.  The result is undefined, if my
memory is correct.  May have to revert to the mechanism I was working on
that uses listen/unlisten before your ISO API.

> 
> > Another issue that I'm contending with is a driver for a non-PCI 1394
> > link layer chip (TI's TSB12LV32).  The old talk/untalk, listen/unlisten
> > interface would actually work with this chip (once I get a driver
> > written).  I realize that I'm probably one of a very small number of
> > people interested in such a thing, but supporting non-PCI chips may be
> > of use for the uCLinux users at some point in time.
> 
> Supporting non-OHCI chipsets was one of the goals of my rawiso
> effort. rawiso does require using the new PCI DMA API (pci_map_*(),
> etc). If your non-PCI device can handle DMA with similar semantics
> then it should work.

This'll take some more investigation with the particular chip I have to
work with.

> 
> Again, remember that rawiso is biased towards IEC 61883 streaming
> applications. If it can be bent into handling other things, great,
> otherwise you may want to consider just using the old-style
> talk/untalk API. (there is nothing really wrong with it, only that it
> is not suitable for 61883-type streaming :)
> 
> Regards,
> Dan

Thanks again.
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




