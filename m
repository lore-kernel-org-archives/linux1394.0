Subject: RE: Minimize the latancy of DVTS
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <NDBBLGIKBJENLAMOLFHGOEPJBIAB.mknecht@controlnet.com>
References: <NDBBLGIKBJENLAMOLFHGOEPJBIAB.mknecht@controlnet.com>
Message-Id: <1046375139.20328.2024.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 11:46:18 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Dan Dennedy <dan@dennedy.org>, Dan Maas <dmaas@maasdigital.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-02-27 at 11:19, Mark Knecht wrote:
> >
> > Clause 8.4.2.4 clearly states that owners of iso resources must
> > reallocate as soon as possible after a bus reset.  Furthermore, if a
> > resource cannot be reallocated then the associated talker must be told
> > to cease transmission.
> 
> Agreed, as far as you go. As I said earlier, assuming no change in topology,
> the Cycle Master (and probably the IRM and BM also) will not change. With no
> change in topology, Clause 8.4.2.2 states clearly that the Cycle Master can
> resume transmitting Cycle Start packets, and Iso talkers prior to the bus
> reset may resume talking WITHOUT making new reservations.

I was only talking about channel and bandwidth reallocation by owners of
those resources after a bus reset.  But, yes you are correct in that the
if the cycle master stays the same it can continue send Cycle Start
packets immediately thus allowing nodes to continue sending iso data for
up to 1 second without the reallocations happening.

> > (To clarify one of my previous messages, new iso resource allocations
> > must wait 1000 ms after a bus reset before making the new allocations.)
> 
> This gets to the key issue, I think. The requirement to wait 1 second (what
> clause please?) to make new reservations is intended to allow the EXISTING

Clause 8.4.2.8 says that nodes must wait 1 second after a bus reset
before making the new allocations.


> talkers the opportunity to renew their EXISTING reservations for both
> channels and bandwidth. Therefore, even if the IRM did move (no topology
> change, but the Link in the current IRM went to an inactive state, or it
> abdicated its desire to be the IRM, and some other device became the IRM)
> the existing Cycle Master and existing Iso talkers can continue without
> undue interruption.
> Do we agree?
> 
> If we do, and if the bus resets are ASBR's, then the video transfer should
> be able to continue without errors.

It may even be possible to survive a long bus reset if there is enough
buffering on the receiving end.  Clause 3.9.2.1 in  1394a-2000 indicates
the the reason for the arbitrated bus reset is to allow device designer
to use smaller buffers for smooth iso communication.  This implies that
with enough buffering it should be possible for iso communication to
survive a long bus reset.

> 
> >
> > Some functionality that I think is missing that could help keep the bus
> > a little more stable across bus resets is to properly set the force_root
> > bit on the root node (as the spec says to do) and add the proper cycle
> > master selection.  If this is already done in the linux1394 stack, then
> > ignore my suggestion.
> 
> I completely agree, as part of our Bus Manager operation, but not just part
> of the 'stack'. We should not (as per 1394) be doing ANY of that if we are
> not bus manager. Agree?

I interpret clause 8.2.4.6 about determining the Cycle Master to say
that the IRM is responsible for setting the force_root bit (as well as
the other responsibilities in that section) in the absence of a bus
manager.

Enjoy,
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




