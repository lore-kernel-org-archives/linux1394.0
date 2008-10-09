Date: Thu, 9 Oct 2008 11:40:18 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [patch] prevent bus reset loops with 6-port hubs
Message-ID: <20081009154018.GA11834@redhat.com>
References: <20081009141012.GA9241@redhat.com>
	<48EE1EDD.3050207@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <48EE1EDD.3050207@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Oct 09, 2008 at 05:10:21PM +0200, Stefan Richter wrote:
> Jay Fenlason wrote:
> > With certain hardware topologies (apparently mostly involving 6-port
> > hubs) juju can get into a bus-reset loop, where it attempts to set the
> > gap count on all devices, and succeeds for every device except its own
> > interface, causing it to attempt to set the gap count again.
> 
> Yes, the breed of 6-port 1394a hubs --- i.e. TI TSB41LV06A --- is
> quirky.  Its particular behaviour depends somewhat on what other PHYs
> are connected though.  http://bugzilla.kernel.org/show_bug.cgi?id=11349
> is one example.  TI have one erratum documented for their PHYs but it is
> different from this.
> 
> I've got two questions to better understand the issue which you saw:
> 
> > 2: correcting the bm_retries logic to survive apparent changes in bus
> >    topology from bus resets coming in faster than we can handle them.
> >    The six-port hub, in particular, appears to generate a bus reset
> >    immediately after we do.
> 
> Is there *one* self-ID-complete event with the generation incremented by
> more than 1?
> 
> Or are there two self-ID-complete events?  If the latter,
>   - do they look as if nodes are going away and returning?
>   - Was the hub the initiator of the first or the second bus reset?
> 
> If the former, is the local node or the hub shown as initiator of the reset?

Here's the relevant part of the log:

firewire_core: phy config: card 1, new root=ffc5, gap_count=7,
short=1, retries=1
firewire_ohci: IRQ 00000001 AT_req
firewire_ohci: AT ack_complete, phy config packet, 05c70000
firewire_ohci: IRQ 00020010 AR_req busReset
firewire_ohci: IRQ 00020000 busReset
firewire_ohci: AR evt_bus_reset, generation 3
firewire_ohci: IRQ 00020000 busReset
firewire_ohci: AR evt_bus_reset, generation 4
firewire_ohci: IRQ 00020000 busReset
firewire_ohci: IRQ 00020000 busReset
firewire_ohci: IRQ 00020000 busReset
firewire_ohci: IRQ 00020000 busReset
firewire_ohci: IRQ 00020000 busReset
firewire_ohci: IRQ 00020000 busReset
firewire_ohci: IRQ 00020000 busReset
firewire_ohci: IRQ 00020000 busReset
firewire_ohci: IRQ 00020000 busReset
firewire_ohci: IRQ 00020000 busReset
firewire_ohci: IRQ 00030000 selfID busReset
firewire_ohci: IRQ 00020000 busReset
firewire_ohci: IRQ 00020000 busReset
firewire_ohci: 7 selfIDs, generation 4, local node ID ffc5
firewire_ohci: selfID 0: 80478480, phy 0 [p..] S400 gc=7 -3W L
firewire_ohci: selfID 0: 81478490, phy 1 [p-.] S400 gc=7 -3W L
firewire_ohci: selfID 0: 82478490, phy 2 [p-.] S400 gc=7 -3W L
firewire_ohci: selfID 0: 83478490, phy 3 [p-.] S400 gc=7 -3W L
firewire_ohci: selfID 0: 840780fd, phy 4 [ccc] S400 gc=7 +0W  
firewire_ohci: selfID n: 84839000, phy 4 [cp-.....]
firewire_ohci: selfID 0: 857f8976, phy 5 [-c-] S400 gc=63 +15W Lci
firewire_core: skipped bus generations, destroying all nodes

So there's one self-id-complete with the generation changed from 2 to
4.  The card is listed as initiator on the generation 4 bus reset.
There's no way to tell from here who was initiator for the generation
3 bus reset.

I have a more complete log if you'd like--it's full of config-rom
reading noise, but shows the whole history from the insertion of the
module through the bus stabilization with gap_count 7 in generation 5.

I think in theory the generation 5 bus reset is unneeded, if we
somehow knew that all we need to do is fix up our own gap_count, we
could simply write the PHY register and be done.  But there's no easy
way to know that with the current code, and an extra bus reset is a
small price to pay for not having to massively rewrite things.

> > 4: Manually setting the gap count in the PHY register of our interface
> >    immediately after sending a PHY control packet to set the gap count
> >    of all other devices on the bus.
> 
> So local node --- but no other node! --- misses the PHY control packet.
> I wonder why that is.  Sounds like a bug of the card.  What card and
> PHY/link chips are these, or can you reproduce it on different cards too?

I didn't see anything in the spec saying the local phy is required to
receive and respond to outgoing phy config packets.  Perhaps I missed
it in my paging through different parts of the spec(s), though.

> >  		fw_send_phy_config(card, new_root_id, generation, gap_count);
> > -		fw_core_initiate_bus_reset(card, 1);
> > -	}
> > +		fw_core_initiate_bus_reset(card, short_reset);
> > +		if ( card->gap_count != gap_count)
> > +			card->driver->update_phy_reg(card, 1, 0x3F, gap_count);
> 
> Hmm.  Shouldn't the PHY register be written before the bus reset?  Doing
> it after the reset goes against the rules how gap counts are to be set.

If I write it before or with the bus reset (the long bus reset bit is in
the same register), it doesn't stick--the bus reset appears to reset
the gap_count to 63.  I don't see any harm in setting it immediately
afterward, especially if it works.

			-- JF



