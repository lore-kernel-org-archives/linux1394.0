Subject: Re: 1394a acknowledge codes
From: Mark Knecht <markknecht@comcast.net>
In-Reply-To: <200402270120.i1R1KXHt024578@einhorn.in-berlin.de>
References: <200402270120.i1R1KXHt024578@einhorn.in-berlin.de>
Message-Id: <1077858644.6203.4.camel@marksmusic.myvnc.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 26 21:22:00 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: mknecht@controlnet.com, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Thu, 2004-02-26 at 17:23, Stefan Richter wrote:
> On 26 Feb, Mark Knecht wrote:
> > I will add that it is not a requirement that hardware (Links in this
> > case) support ACK_BUSY_AB protocols.
> 
> Indeed.
> 
> Though I am still puzzled what portions of the outbound/inbound/
> single-phase/dual-phase protocols are mandatory and what are purely
> optional according to 1394/1394a. Maybe I need a weekend off to
> understand the wording. %-/

Single phase, ACK_BUSY is all that's required. The A/B stuff is purely
optional.

> 
> > Also, the idea (as I remember it) was to guarantee that the 
> > next time the Async transaction was retried it would be guaranteed to 
> > get through.
> 
> Or perhaps not actually *the* next time but one of the next times
> as soon as resources come back.

Could be, certainly. 
> 
> > if the packet isn't accepted, for whatever reason, and you receive an 
> > ACK_BUSY_A or ACK_BUSY_B back, then you should resend the packet during 
> > the next BUS A cycle (and I don't remember how the hardware figures that 
> > out...)
> 
> A 'B' cycle ends (and an 'A' cycle begins) when all retry_B
> transactions were completed successfully or when four fairness
> intervals passed. And vice versa with single-phase retry mixed
> in. I.e. it is by far not a fixed amount of time. But I realize
> now that this all cannot easily be done in software since the
> software had to be well aware of hardware states. I was confused
> at first because the single and dual phase retries are associated
> with the transaction layer which I thought would always be
> completely software.

I have completely forgotten that part about 4 fairness intervals. At
least that's pretty easy to see how a Link would keep track.

> 
> > I'm sure this all makes sense in specific contexts, but most likely ones 
> > I don't work in.
> 
> Looks like it was intended as a way to push a certain amount of
> retry policy into silicon in hope to disburden upper layers.

Yes, and also to make it happen quickly, and I think not propagate a lot
of transaction retries back across the PCI bus which has been getting
more and more congested as the years go by...

Take care,
Mark




