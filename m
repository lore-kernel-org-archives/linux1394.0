Subject: Re: Minimize the latancy of DVTS
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <1046325853.1894.145.camel@kino.dennedy.org>
References: <OF1C36CDA2.E3D4C7BA-ONC1256CDA.00037666@guardianit.se>
	 <20030226200739.B23153@morpheus> <1046310796.1781.9.camel@Godzilla>
	 <20030226221244.A23412@morpheus>  <1046317243.2297.12.camel@Godzilla>
	 <1046318432.1894.66.camel@kino.dennedy.org>
	 <1046324285.1043.54.camel@titanium>
	 <1046325853.1894.145.camel@kino.dennedy.org>
Message-Id: <1046327735.1043.72.camel@titanium>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 22:36:10 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Mark Knecht <markknecht@attbi.com>, Dan Maas <dmaas@maasdigital.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-02-26 at 22:04, Dan Dennedy wrote:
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

I think that if you want to keep your same channel you may need to do
the channel reallocation much sooner than 1 second.  I seem to recall,
that new channel allocations can be made within a few hundred
microseconds (don't remember the exact value, need to look it up).

There's also another problem I just thought of.  If you have 2 separate
1394 networks with traffic and then connect them, you may have
contention over channel usage.  I don't know off the top of my head how
this situation is handled by the spec however.  

-- 
Steve Kinneberg <kberg@pobox.com>




