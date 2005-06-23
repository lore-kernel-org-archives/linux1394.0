Subject: Re: xmit isoch hangs
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <5b299a799c14569f5f42ddce5f5a2df9@miriamtech.com>
References: <be46a56c46cdce0513c6ea85aea7e288@key.net>
	 <5b299a799c14569f5f42ddce5f5a2df9@miriamtech.com>
Message-Id: <1119562413.5160.9.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 23 14:44:03 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ken Treis <ken@miriamtech.com>
Cc: Travis Griggs <tgriggs@key.net>, linux1394-devel@lists.sourceforge.net

On Thu, 2005-06-23 at 14:12 -0700, Ken Treis wrote:
> On Jun 23, 2005, at 12:26 PM, Travis Griggs wrote:
> 
> > Begin forwarded message:
> >
> >> From: Dan Dennedy <dan@dennedy.org>
> >> Date: June 22, 2005 19:08:22 PDT
> >> To: Travis Griggs <tgriggs@key.net>
> >> Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>
> >> Subject: Re: xmit isoch hangs
> >>
> >> No because of the meaning of n_packets in each case. The xmit case
> >> creates a problem when the xmit buffer underflows. In that case, 
> >> libraw
> >> would send max #packets before DMA has a chance to send the first new
> >> packet. Due to the way the DMA descriptor design maintains a "gap" 
> >> where
> >> the current last descriptor indicates end-of-program, when sending max
> >> #packets the gap ends up not incrementing because it goes full circle!
> >> So the DMA is still at the same stop point and can not resume. IMO, it
> >> is safer to just not send max #packets and avoid the situation all
> >> together rather than to detect it and workaround it.
> 
> Hi Dan,
> 
> Given that we don't want to fill the ring buffer to the point of 
> wrap-around, should we also change the guard clause in (kernel) iso.c, 

you meant raw1394.c

> line 2509:
> 
>     if (upackets.n_packets > hpsb_iso_n_ready(fi->iso_handle))
>        return -EINVAL;
> 
> to something like ">= hpsb_iso_n_ready"? The libraw patch will now 
> ensure that we don't hit that condition, but if that's really a 
> limitation of the driver then it seems the driver should enforce it.

Yes, I was not happy with leaving the driver exposed to the problem.
Originally, I was thinking of something lower level and more specific to
the problem, but this simple guard might be better.

> Thanks again for the patch. In our tests, things are working OK so far.

Good, are you working with Travis Griggs or did you run into this
problem as well?





