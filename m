From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: Minimize the latancy of DVTS
Message-ID: <NDBBLGIKBJENLAMOLFHGGEACBJAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <1046325853.1894.145.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 13:11:19 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>


> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Dan
> Dennedy
> Sent: Wednesday, February 26, 2003 10:04 PM
> To: Steve Kinneberg
> Cc: Mark Knecht; Dan Maas; Linux1394dev
> Subject: Re: Minimize the latancy of DVTS
>
>
> On Thu, 2003-02-27 at 00:38, Steve Kinneberg wrote:
> > Iso communication and channel allocation is a different story all
> > together.  Iso channels are _allowed_ to continue transmitting on their
> > old channel for up to 1 second after the bus reset.  Nodes that have
> > allocated a channel prior to the bus reset may attempt to reallocate the
> > exact same channel number as soon as the IRM is determined.  New bus
> > channel allocations must wait a short duration after the bus reset
> > before allocating a channel.  This is to allow channel owners to keep
> > the channels they allocated prior to the bus reset.
>
> I see. If I can guarantee (hope?) my bus reset handler can complete it
> in 1s, then I can simply reallocate existing channels with IRM. My reset
> handler also needs to do a few async transactions to read each node's
> GUID to determine which receiving devices are still online and map them
> to their new phy IDs (ala nodemgr). Alternatively, I could parse /proc.
> I suppose I could re-allocate all my channels in an initial phase and
> then deallocate the channels of the offline receivers after that
> discovery phase.

Dan,
   So I'm curious as to whether we made life seem a bit easier?

1) If a reset happens, and there is no change in the Cycle Master, then
independent of everything else, you go right on transmitting on the channels
you had allocated prior to the bus reset.

2) The Linux stack needs to identify the start of a 1 second period of time.
(Using the Seconds_Count part of the Cycle Time register)

3) You need to reallocate your existing channels and bandwidth within that 1
second time

4) If you do that successfully, then you do not have to do anything else.
You just go one transmitting.

5) If there was a change in the topology, (with or without a change in the
Cycle Master) then you might be interested in whether that effected your
listeners.

6) If you are interested in knowing whether the listening devices are out
there, you can do whatever you wish whenever you want. You might do this
after a bus reset, after every 60 seconds, or in the middle of the night.
You  should, however, do this out of critical path of the bus trying to
reestablish itself. Following a bus reset, many devices are going to be
looking around, trying to find out who's out there and what's happened.
There are new guidelines on how to do this in the 1394.1 spec, but basically
the thought is don't do more on the bus than you need to do. Technically, if
you've reestablished your right to transmit, then you should just go on and
transmit until you NEED to know if your listeners are out there. Remember,
and I think this is important, you should really NOT try to discover the
state of your clients for at least 1 second following a bus reset BECAUSE
all the other talkers on the bus are busy trying to reallocate their
channels and bandwidth also. You're GUID storm gets in their way of
establishing their right to be there. You will not hurt anything by
transmitting for 30 seconds after a bus reset, then trying to discover the
state of your clients, and then deallocating the bandwidth and channels if
they are gone.

   As Steve said previously, there isn't anything supposed to be any
requirement other than buffering to basically survive bus reset and go on
with Iso transmissions. There is the issue that with long or short bus
resets a Cycle Start packet or two may disappear. If this happens, then on
the transmitting side, the receiving side, or both, someone may have to
determine how to best use the packets they have. On the transmitting side,
you should not transmit a packet whose presentation time has passed. On the
receiving side there are probably things being done in AMDTP already to deal
with this. (Or there should be!) ;-)

   Anyway, I know from a lot of 1394 committee meetings, both 1394a and
1394.1, the intention was to make this really work, if the devices did what
made sense. Hardware can help, as in the case of TI's dvLink chips, but
writing the software/firmware with the right POV is the most important.

   Good luck!

Cheers,
Mark





