From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: isochronous bandwith
Message-ID: <NDBBLGIKBJENLAMOLFHGCEJGBPAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <20030502162114.A14245@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  2 13:26:04 2003
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

Dan,
   Very interesting info. I'll go do a bit of research. I do not believe
that our OHCI design works this way, but I shall poke about...

thanks,
Mark

> -----Original Message-----
> From: Dan Maas [mailto:dmaas@maasdigital.com]
> Sent: Friday, May 02, 2003 1:21 PM
> To: Mark Knecht
> Cc: linux1394-devel@lists.sourceforge.net
> Subject: Re: isochronous bandwith
>
>
> * Mark Knecht (mknecht@controlnet.com) wrote:
> >    I'm confused. The 'Maximum Iso Packet Size' is set by the 1394
> > spec, and it isn't (to the best of my knowledge) changed by the OHCI
> > spec. What do you mean 'less than half of the maximum iso packet
> > size with one channel'?
>
> All I know is from my own experiments... e.g. if the OHCI card lets
> you send a maximum of 1500-byte iso packets on one channel at S100,
> then on two channels you won't actually be able to send 750-byte
> packets. (these numbers are approximate - I think either Dan Dennedy
> or Travis Griggs once measured the actual limits and posted them to
> the list). The maximum packet size when transmitting on eight channels
> is surprisingly low - something like 40 or 50 bytes!
>
> When I say "the OHCI card won't let you send XX-byte packets," I mean
> the DMA context will actually freeze and refuse to transmit any data
> if you queue a packet larger than the limit. The OHCI card has a hard,
> fixed limit for packet size which is a function of the bus speed
> (S100/200/400) and number of channels transmitting concurrently. (I
> don't think this issue is addressed in the OHCI spec, it's just my
> experience - if you have a better source of info I would be glad to
> hear it!)
>
> Again, I don't know much about the 1394 spec, I'm just speaking from
> my experience with the OHCI controller. Don't let me dissuade you from
> trying your own experiments! I am far from knowing everything there is
> to know about isochronous transmission! :)
>
> Dan
>
>





