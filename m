Subject: Re: Packet per buffer mode
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030109095343.A23851@morpheus>
References: <1042115885.1750.10.camel@jeckle>
	 <20030109095343.A23851@morpheus>
Message-Id: <1042124550.715.710.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  9 07:14:03 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Mathew Spencer <mxs@adv.sonybpe.com>, "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-01-09 at 09:53, Dan Maas wrote:
> * Mathew Spencer (mxs@adv.sonybpe.com) wrote:
> > As the packets can be quite small (8 quadlets), and as the current
> > iso recv dma programs use buffer fill mode it takes a /very/ long
> > time for an interrupt to be recieved from the ochi device.
> 
> Argh, ouch... I just spent a LOT of effort moving *away* from
> packet-per-buffer mode so that we could do multi-channel
> reception. But, I see you have a good reason for needing it. Sigh...

fyi, this is in the context of the rawiso API work.

> Your best bet for now is to just write your own ISO code, a la dv1394
> and video1394. One of these days I guess I'll have to offer
> packet-per-buffer again as an option. The to-do list for isochronous
> 1394 is pretty long already :(.

While the approach of dv1394 and video1394 is not recommended, it may
make experimentation easier. While video1394 uses buffer fill mode,
dv1394 uses packet-per-buffer mode and has all the kinks worked out now
to deal with the use of iso tasklets for interrupts.





