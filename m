From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: Minimize the latancy of DVTS
Message-ID: <NDBBLGIKBJENLAMOLFHGOEPJBIAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <1046372206.21708.2000.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 11:20:14 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Dan Dennedy <dan@dennedy.org>, Dan Maas <dmaas@maasdigital.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

> > 1) The Bus Manager. (BM) Responsible for activation of the Cycle Master,
> > performance optimization, power management, speed management
> and topology
> > management. There may or many not be a Bus Manager. (1394-1995 - Clause
> > 8.1.4)
>
> In the absence of a Bus Manager, the IRM gets the responsibility to
> select and activate the Cycle Master.  I don't think the linxu1394 code
> actually does that.  I think that it just depends on the root node
> automatically being the cycle master.

Agreed.

>
> Clause 8.4.2.4 clearly states that owners of iso resources must
> reallocate as soon as possible after a bus reset.  Furthermore, if a
> resource cannot be reallocated then the associated talker must be told
> to cease transmission.

Agreed, as far as you go. As I said earlier, assuming no change in topology,
the Cycle Master (and probably the IRM and BM also) will not change. With no
change in topology, Clause 8.4.2.2 states clearly that the Cycle Master can
resume transmitting Cycle Start packets, and Iso talkers prior to the bus
reset may resume talking WITHOUT making new reservations.


>
> (To clarify one of my previous messages, new iso resource allocations
> must wait 1000 ms after a bus reset before making the new allocations.)

This gets to the key issue, I think. The requirement to wait 1 second (what
clause please?) to make new reservations is intended to allow the EXISTING
talkers the opportunity to renew their EXISTING reservations for both
channels and bandwidth. Therefore, even if the IRM did move (no topology
change, but the Link in the current IRM went to an inactive state, or it
abdicated its desire to be the IRM, and some other device became the IRM)
the existing Cycle Master and existing Iso talkers can continue without
undue interruption.

Do we agree?

If we do, and if the bus resets are ASBR's, then the video transfer should
be able to continue without errors.

>
> Some functionality that I think is missing that could help keep the bus
> a little more stable across bus resets is to properly set the force_root
> bit on the root node (as the spec says to do) and add the proper cycle
> master selection.  If this is already done in the linux1394 stack, then
> ignore my suggestion.

I completely agree, as part of our Bus Manager operation, but not just part
of the 'stack'. We should not (as per 1394) be doing ANY of that if we are
not bus manager. Agree?

Cheers,
Mark





