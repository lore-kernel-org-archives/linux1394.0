Date: Fri, 10 Oct 2008 16:24:46 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [patch] prevent bus reset loops with 6-port hubs
Message-ID: <20081010202446.GA3316@redhat.com>
References: <20081009141012.GA9241@redhat.com>
	<48EE1EDD.3050207@s5r6.in-berlin.de>
	<20081009154018.GA11834@redhat.com>
	<tkrat.756db155aa801593@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <tkrat.756db155aa801593@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Oct 09, 2008 at 07:40:24PM +0200, Stefan Richter wrote:
> Jay Fenlason wrote:
> > On Thu, Oct 09, 2008 at 05:10:21PM +0200, Stefan Richter wrote:
> >> Is there *one* self-ID-complete event with the generation incremented by
> >> more than 1?
> >> 
> >> Or are there two self-ID-complete events?  If the latter,
> >>   - do they look as if nodes are going away and returning?
> >>   - Was the hub the initiator of the first or the second bus reset?
> >> 
> >> If the former, is the local node or the hub shown as initiator of the reset?
> > 
> > Here's the relevant part of the log:
> > 
> > firewire_core: phy config: card 1, new root=ffc5, gap_count=7,
> > short=1, retries=1
> > firewire_ohci: IRQ 00000001 AT_req
> > firewire_ohci: AT ack_complete, phy config packet, 05c70000
> > firewire_ohci: IRQ 00020010 AR_req busReset
> > firewire_ohci: IRQ 00020000 busReset
> > firewire_ohci: AR evt_bus_reset, generation 3
> > firewire_ohci: IRQ 00020000 busReset
> > firewire_ohci: AR evt_bus_reset, generation 4
> > firewire_ohci: IRQ 00020000 busReset
> > firewire_ohci: IRQ 00020000 busReset
> > firewire_ohci: IRQ 00020000 busReset
> > firewire_ohci: IRQ 00020000 busReset
> > firewire_ohci: IRQ 00020000 busReset
> > firewire_ohci: IRQ 00020000 busReset
> > firewire_ohci: IRQ 00020000 busReset
> > firewire_ohci: IRQ 00020000 busReset
> > firewire_ohci: IRQ 00020000 busReset
> > firewire_ohci: IRQ 00020000 busReset
> > firewire_ohci: IRQ 00030000 selfID busReset
> > firewire_ohci: IRQ 00020000 busReset
> > firewire_ohci: IRQ 00020000 busReset
> > firewire_ohci: 7 selfIDs, generation 4, local node ID ffc5
> > firewire_ohci: selfID 0: 80478480, phy 0 [p..] S400 gc=7 -3W L
> > firewire_ohci: selfID 0: 81478490, phy 1 [p-.] S400 gc=7 -3W L
> > firewire_ohci: selfID 0: 82478490, phy 2 [p-.] S400 gc=7 -3W L
> > firewire_ohci: selfID 0: 83478490, phy 3 [p-.] S400 gc=7 -3W L
> > firewire_ohci: selfID 0: 840780fd, phy 4 [ccc] S400 gc=7 +0W  
> > firewire_ohci: selfID n: 84839000, phy 4 [cp-.....]
> > firewire_ohci: selfID 0: 857f8976, phy 5 [-c-] S400 gc=63 +15W Lci
> > firewire_core: skipped bus generations, destroying all nodes
> > 
> > So there's one self-id-complete with the generation changed from 2 to
> > 4.  The card is listed as initiator on the generation 4 bus reset.
> > There's no way to tell from here who was initiator for the generation
> > 3 bus reset.
> 
> Right, a self-ID-complete event and a valid self ID buffer for a long
> enough period is required for software to determine the initiator,
> because this info is of course only in the self IDs.
> 
> > I have a more complete log if you'd like--it's full of config-rom
> > reading noise, but shows the whole history from the insertion of the
> > module through the bus stabilization with gap_count 7 in generation 5.
> > 
> > I think in theory the generation 5 bus reset is unneeded, if we
> > somehow knew that all we need to do is fix up our own gap_count, we
> > could simply write the PHY register and be done.  But there's no easy
> > way to know that with the current code, and an extra bus reset is a
> > small price to pay for not having to massively rewrite things.
> 
> The bus reset after setting the gap count is required as per IEEE 1394a
> clause 8.4.6.2 to prepare for the case that new nodes join the bus. 

lspci -v says
05:0d.0 FireWire (IEEE 1394): VIA Technologies, Inc. VT6306 Fire II IEEE 1394
OHCI Link Layer Controller (rev 46) (prog-if 10 [OHCI])
        Subsystem: VIA Technologies, Inc. VT6306 Fire II IEEE 1394
OHCI Link Layer Controller
        Flags: bus master, medium devsel, latency 64, IRQ 225
        Memory at ff2ff800 (32-bit, non-prefetchable) [size=2K]
        I/O ports at cc80 [size=128]
        Capabilities: [50] Power Management version 2

So it's a 1394 controller, not a 1394a controller, and hence does not
act according to the 1394a spec.

> >> > 4: Manually setting the gap count in the PHY register of our interface
> >> >    immediately after sending a PHY control packet to set the gap count
> >> >    of all other devices on the bus.
> >> 
> >> So local node --- but no other node! --- misses the PHY control packet.
> >> I wonder why that is.  Sounds like a bug of the card.  What card and
> >> PHY/link chips are these, or can you reproduce it on different cards too?
> > 
> > I didn't see anything in the spec saying the local phy is required to
> > receive and respond to outgoing phy config packets.  Perhaps I missed
> > it in my paging through different parts of the spec(s), though.
> 
> 1394a clause 4.3.4.3 says "Both of these actions [i.e. the effects of
> the R, T, and gap_cnt fields in a PHY config packet] shall be effected
> for all nodes (including the originator by means of the PHY
> configuration packet".  Since manipulation of the gap count has to be
> atomic for the whole bus, there is only one way to make that work:  A
> PHY which is coupled with an active link needs to listen to PHY
> configuration packets which come through its PHY--link interface.
> However, I also don't find something explicit in the spec about this.

Since this was added in 1394a, presumably 1394 controllers can behave
differently?

> >> >  		fw_send_phy_config(card, new_root_id, generation, gap_count);
> >> > -		fw_core_initiate_bus_reset(card, 1);
> >> > -	}
> >> > +		fw_core_initiate_bus_reset(card, short_reset);
> >> > +		if ( card->gap_count != gap_count)
> >> > +			card->driver->update_phy_reg(card, 1, 0x3F, gap_count);
> >> 
> >> Hmm.  Shouldn't the PHY register be written before the bus reset?  Doing
> >> it after the reset goes against the rules how gap counts are to be set.
> > 
> > If I write it before or with the bus reset (the long bus reset bit is in
> > the same register), it doesn't stick--the bus reset appears to reset
> > the gap_count to 63.
> 
> Either there were really two bus resets, or the PHY does not implement
> the gap_count field in its register map correctly:  See 1394a clause
> 5B.1 (page 127, first paragraph).

1394a again.

> > I don't see any harm in setting it immediately afterward, especially if
> > it works.
> 
> See above:  1.) The gap count is supposed to be updated atomically
> across the whole bus, 2.) there "shall" be a bus reset right after a PHY
> config packet with T=1 was transmitted.
> 
> Does your card behave better if you pass the gap count from the bus
> manager code down to fw_core_initiate_bus_reset? Like such:
> 
> /* fw-transaction.h */
> #define PHY_GAP_COUNT		0x3f
> 
> /* fw-card.c */
> int fw_core_initiate_bus_reset(struct fw_card *card,
> 			       bool short_reset, int gap_count)
> {
> 	int reg = short_reset ? 5 : 1;
> 	int set = short_reset ? PHY_BUS_SHORT_RESET : PHY_BUS_RESET;
> 	int clear = gap_count ? PHY_GAP_COUNT : 0;
> 
> 	if (short_reset && gap_count)
> 		card->driver->update_phy_reg(card, 1, clear, gap_count);
> 
> 	return card->driver->update_phy_reg(card, reg,
> 					    clear, set | gap_count);
> }

Nope.  My test code actually inlined the call to update_phy_reg
instead of changing the definition of fw_core_inititate_bus_reset(),
but the register writes were the same as what your code would do, and
it didn't work.  I blame it on the 6306 being a 1394 controller.

			-- JF



