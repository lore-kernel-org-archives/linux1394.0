Subject: Re: Minimize the latancy of DVTS
From: Mark Knecht <markknecht@attbi.com>
In-Reply-To: <20030226231219.A23542@morpheus>
References: <OF1C36CDA2.E3D4C7BA-ONC1256CDA.00037666@guardianit.se>
	<20030226200739.B23153@morpheus> <1046310796.1781.9.camel@Godzilla>
	<20030226221244.A23412@morpheus>
	<1046317914.1894.57.camel@kino.dennedy.org> 
	<20030226231219.A23542@morpheus>
Message-Id: <1046322722.2673.51.camel@Godzilla>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 21:13:07 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Dan Dennedy <dan@dennedy.org>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-02-26 at 20:12, Dan Maas wrote:
> * Dan Dennedy (dan@dennedy.org) wrote:
> > It's quite slick! I can have 2 analog converters on a single bus with
> > independent clips playing to each, unplug one, and the other restarts
> > (with interruption). Then, if I plug the converter back in, it restarts
> > the second, and commences playback on the first unit from where it left
> > off. With converters on independent ports/busses, of course there is no
> > interruption.
> 
> That is really cool. Yes, eventually I do want to handle all of the
> CMP/channel allocation stuff in user-space. This will involve the
> libiec61883 library, and may require that we run a user-space daemon
> in the background to act as a watchdog/arbiter of resources. (irmd?
> iec61883d?)

I agree. It does sound very slick!

> 
> Mark, is it really possible to transmit a DV stream during a bus reset
> "seamlessly," with no dropped packets? If so, I'd definitely like to
> support this, since it will help me out too.
> 

Responding to both Dan's emails from this email:

   Seamlessly will be an interesting thing to prove. Some of this is
based on 1394a short bus resets, and that will only happen if you are
using a 1394a Phy. Possibly we don't use short bus resets correctly
(more accurately  don't take advantage of) in our stack? We can talk
more about that. Luckily, the OHCI spec states that OHCI compliant
boards must use a 1394a Phy, and as far as I know they all do, so we
should be able to use SBRs. (SBRs are only about 4mS or so, so they
should be able to happen and not be any different than a short Async
packet.)

   I will have to look up the proper part in the 1394 spec tomorrow at
the office as I do not have it here at home. However, I am quite sure
from memory that the 1394 spec states that allocated Iso channels and
bandwidth are guaranteed for 1 second following any bus reset. (That's
in 1394-1995) The idea was that within that time any transmitting Iso
device would have an opportunity to go back and renew its right to drive
that channel.

   WRT OHCI and how it handles this, we need to remember that OHCI is a
subset of the 1394 spec. OHCI may indeed turn off Iso transmission on a
bus reset. I'll look into that. (I'm not an OHCI guy, although I am
learning a lot right now in this area.) 

   The only way this reservation of Iso channels would work _easily_
would be for the IRM to _NOT_ change, and I _think_ the spec states that
_unless_ the new manager is more capable than the old one, then the old
one would remain the IRM. (Am I confused by IRM and BM?) Certainly it
makes sense not to change the IRM for no good reason, as the current
settings would be lost, all transmitting devices would have to allocate
new channels, the channels would most certainly change, and then every
listening device would have to find the right channel to display the
right picture or play the right audio. This makes no sense, and there
was no good reason to allow it, so I know we did this somewhere.

   And as I typed that, I remember that a lot of it is in the 1394.1
bridge spec which has not been released officially, to the best of my
knowledge, so maybe this isn't truly 'legal' today, although the
high-end 1394 guys are almost certainly following this process. (I'm
highly certain of this, sans any stupid mistakes I'm making here by
doing this much from memory.)

   Anyway, I'll look this up tomorrow and get back to you.

With best regards,
Mark




