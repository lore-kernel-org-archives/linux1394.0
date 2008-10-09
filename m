Message-ID: <48EE1EDD.3050207@s5r6.in-berlin.de>
Date: Thu, 09 Oct 2008 17:10:21 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] prevent bus reset loops with 6-port hubs
References: <20081009141012.GA9241@redhat.com>
In-Reply-To: <20081009141012.GA9241@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> With certain hardware topologies (apparently mostly involving 6-port
> hubs) juju can get into a bus-reset loop, where it attempts to set the
> gap count on all devices, and succeeds for every device except its own
> interface, causing it to attempt to set the gap count again.

Yes, the breed of 6-port 1394a hubs --- i.e. TI TSB41LV06A --- is
quirky.  Its particular behaviour depends somewhat on what other PHYs
are connected though.  http://bugzilla.kernel.org/show_bug.cgi?id=11349
is one example.  TI have one erratum documented for their PHYs but it is
different from this.

I've got two questions to better understand the issue which you saw:

> 2: correcting the bm_retries logic to survive apparent changes in bus
>    topology from bus resets coming in faster than we can handle them.
>    The six-port hub, in particular, appears to generate a bus reset
>    immediately after we do.

Is there *one* self-ID-complete event with the generation incremented by
more than 1?

Or are there two self-ID-complete events?  If the latter,
  - do they look as if nodes are going away and returning?
  - Was the hub the initiator of the first or the second bus reset?

If the former, is the local node or the hub shown as initiator of the reset?

> 4: Manually setting the gap count in the PHY register of our interface
>    immediately after sending a PHY control packet to set the gap count
>    of all other devices on the bus.

So local node --- but no other node! --- misses the PHY control packet.
I wonder why that is.  Sounds like a bug of the card.  What card and
PHY/link chips are these, or can you reproduce it on different cards too?

>  		fw_send_phy_config(card, new_root_id, generation, gap_count);
> -		fw_core_initiate_bus_reset(card, 1);
> -	}
> +		fw_core_initiate_bus_reset(card, short_reset);
> +		if ( card->gap_count != gap_count)
> +			card->driver->update_phy_reg(card, 1, 0x3F, gap_count);

Hmm.  Shouldn't the PHY register be written before the bus reset?  Doing
it after the reset goes against the rules how gap counts are to be set.
-- 
Stefan Richter
-=====-==--- =-=- -=--=
http://arcgraph.de/sr/



