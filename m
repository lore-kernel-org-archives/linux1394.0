From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: Minimize the latancy of DVTS
Message-ID: <NDBBLGIKBJENLAMOLFHGMEONBIAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <1046327735.1043.72.camel@titanium>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 08:10:02 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>, Dan Dennedy <dan@dennedy.org>
Cc: Dan Maas <dmaas@maasdigital.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

Steve, Dan & Dan,
   Good morning. I was thinking about how to approach this discussion
overnight. My thought is to make sure we agree on who all the players on the
bus are, what their functions are, and how they are chosen. Doing this makes
a small list. Hopefully we can agree on the list first, and then find the
definition of what each one does. At this point I do see Steve's point on
the IRM changing after a bus reset, so there's one mistake I made yesterday.
Also, I do understand that this may or may not be the way the Linux
implementation works. I'm not concerned about how we have it implemented
right now, but just in helping make a common vision of how it is supposed to
work that we agree upon.

   FYI - This is not a complete discussion (yet) but I'll send it along to
get the ball rolling. The list of players that I know about, and what they
do, is as follows:

1) The Bus Manager. (BM) Responsible for activation of the Cycle Master,
performance optimization, power management, speed management and topology
management. There may or many not be a Bus Manager. (1394-1995 - Clause
8.1.4)

2) The Isochronous Resource Manager. (IRM) Provides services necessary for
allocation and deallocation of channels and bandwidth. The IRM (if it
exists) is known immediately upon completion of the Self-ID process. The IRM
may implement _some_ of the BM's functions if no BM exists on the bus.
(1394-1995 - Clause 8.1.2)

3) Cycle Master - Provides the Cycle Start packet to the bus and implements
the BUS_TIME register. Chosen by the Bus Manager. (1394-1995 - Clause
8.3.1.4)

4) The 3 functions above can be orthogonal. (I.e. - They may be, and are
often, 3 separate devices.)

5) For the cable environment, all devices capable of being the BM shall set
the 'c' bit in their Self-ID packet. All devices capable of being the IRM
shall set the 'l' bit in their Self-ID packet.

6) IRM after the bus reset is the candidate with both the 'c' and 'l' bits
set and the highest physical ID. (1394-1995 - Clause 8.4.2.3) ((THIS IS
WHERE IS WAS WRONG YESTERDAY, and Steve was right. The IRM can, but
realistically won't, change, unless there has been a topology change.))

7) If the Cycle Master before a bus reset is root, it shall have it's Force
Root bit set by the BM and all other devices will have their Force Root bits
reset, to maintain the same Cycle Master after the reset is complete.
(1394-1995 - Clause 8.4.2.6)

8) If the Cycle Master after a bus reset is not root, then the Bus Master
will set the Cycle Master's Force Root bit and initiate another bus reset.
Following that bus reset, the root device should be the Cycle Master.

9) If the previous Cycle Master remains root (from the self ID packets) then
it SHALL immediately resume sending Cycle Start packets. Any Isochronous
talkers prior to the bus reset MAY immediately resume talking. (1394-1995 -
Clause 8.4.2.2)

   OK, so going this far, upon a bus reset, if there has been no topology
change, and prior to the bus reset the root was Cycle Master, then the root
will still be Cycle Master, the Cycle Master will immediately resume sending
Cycle Start packets, and anyone talking can immediately begin talking again.
(And, sort of obviously, listeners have the same information, so they can
resume listening on the same channels.) There is NO requirement to
reallocate channel or bandwidth to get this far. There is no reason for Iso
traffic to stop longer than the Bus Reset time, plus the Tree Identify,
Self-ID time, even under 1394-1995.

   1394-2000 created the 'Arbitrated Short Bus Reset' capability in the Phy.
This reduced the Bus Reset time down to a few milliseconds. The intention
was for the device that wants to reset the bus to be able to arbitrate for
the bus (I.e. - all transactions in progress complete before the bus reset)
and then create a very fast transaction that signals the bus reset and
starts the Tree-Identify, Self-ID process. The idea was that this can
complete in less than 125uS, and then Iso traffic can resume without
interruption.

   The question about whether your Iso transmission, Dan, can continue on
without a glitch is a dependant on a few things:

1) There has been no topology change, or at least that the Cycle Master
didn't change. This way Cycle Start packets happen immediately, and channels
are maintained, at least for the short term.

2) The bus reset was initiated by an ASBR, not a full bus reset.

3) Being able to eventually reallocate your given channels. this is the '1
second' time I remember, but it's time for breakfast, so I'll look for that
in a little while. It's either in 1394-2000 or 1394.1. (I think!)

   If the above are not true, then I think that you can still continue Iso
transmission without interruption, but the 'glitch' in the middle is longer
and you lose a couple of Iso Cycles.

   I look forward to working with you guys to get a consistent vision of how
all of this is supposed to work.

With best regards,
Mark

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Steve
> Kinneberg
> Sent: Wednesday, February 26, 2003 10:36 PM
> To: Dan Dennedy
> Cc: Mark Knecht; Dan Maas; Linux1394dev
> Subject: Re: Minimize the latancy of DVTS
>
>
> On Wed, 2003-02-26 at 22:04, Dan Dennedy wrote:
> > On Thu, 2003-02-27 at 00:38, Steve Kinneberg wrote:
> > > Iso communication and channel allocation is a different story all
> > > together.  Iso channels are _allowed_ to continue
> transmitting on their
> > > old channel for up to 1 second after the bus reset.  Nodes that have
> > > allocated a channel prior to the bus reset may attempt to
> reallocate the
> > > exact same channel number as soon as the IRM is determined.  New bus
> > > channel allocations must wait a short duration after the bus reset
> > > before allocating a channel.  This is to allow channel owners to keep
> > > the channels they allocated prior to the bus reset.
> >
> > I see. If I can guarantee (hope?) my bus reset handler can complete it
> > in 1s, then I can simply reallocate existing channels with IRM. My reset
> > handler also needs to do a few async transactions to read each node's
> > GUID to determine which receiving devices are still online and map them
> > to their new phy IDs (ala nodemgr). Alternatively, I could parse /proc.
> > I suppose I could re-allocate all my channels in an initial phase and
> > then deallocate the channels of the offline receivers after that
> > discovery phase.
>
> I think that if you want to keep your same channel you may need to do
> the channel reallocation much sooner than 1 second.  I seem to recall,
> that new channel allocations can be made within a few hundred
> microseconds (don't remember the exact value, need to look it up).
>
> There's also another problem I just thought of.  If you have 2 separate
> 1394 networks with traffic and then connect them, you may have
> contention over channel usage.  I don't know off the top of my head how
> this situation is handled by the spec however.
>
> --
> Steve Kinneberg <kberg@pobox.com>
>
>
>
> -------------------------------------------------------
> This SF.net email is sponsored by: Scholarships for Techies!
> Can't afford IT training? All 2003 ictp students receive scholarships.
> Get hands-on training in Microsoft, Cisco, Sun, Linux/UNIX, and more.
> www.ictp.com/training/sourceforge.asp
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>
>





