Date: Wed, 19 Mar 2014 15:19:36 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Generating bus-reset by kernel module in the other subsystem
Message-ID: <20140319151936.4938fe32@stein>
In-Reply-To: <5329886E.50708@sakamocchi.jp>
References: <5326B651.4070309@sakamocchi.jp> <20140317150049.746e82e1@stein>
	<53279837.9000100@sakamocchi.jp>
	<89d82d32-87b4-418f-8d93-64821939270c@email.android.com>
	<20140318143703.20e6ca15@stein> <5329886E.50708@sakamocchi.jp>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 19 Takashi Sakamoto wrote:
> [ 6968.146765] firewire_ohci 0000:0c:06.0: AR evt_bus_reset, generation 27
> [ 6968.146791] firewire_ohci 0000:0c:06.0: 2 selfIDs, generation 27, local node ID ffc0
> [ 6968.146795] firewire_ohci 0000:0c:06.0: selfID 0: 807f8c58, phy 0 [--p] S400 gc=63 -3W Lc
> [ 6968.146799] firewire_ohci 0000:0c:06.0: selfID 0: 81458872, phy 1 [-c.] S400 gc=5 +0W Lci
> ...schedule bus reset...
> [ 6981.329685] firewire_core 0000:0c:06.0: refreshed device fw1
> [ 6981.329719] firewire_ohci 0000:0c:06.0: AR evt_bus_reset, generation 28
> [ 6981.329736] firewire_ohci 0000:0c:06.0: 2 selfIDs, generation 28, local node ID ffc0
> [ 6981.329740] firewire_ohci 0000:0c:06.0: selfID 0: 807f8c5a, phy 0 [--p] S400 gc=63 -3W Lci
> [ 6981.329744] firewire_ohci 0000:0c:06.0: selfID 0: 817f8870, phy 1 [-c.] S400 gc=63 +0W Lc

It is not very surprising that you get I/O failures before the bus reset.
As you can see, the gc (gap count) of the nodes differ before the reset but
are the same after reset.  Gap count is a timing parameter for the PHYs
which govern arbitration.  If gap count is not identical across all PHYs
on a bus, there will be arbitration failures and consequently I/O failures.

The maximum and default gap count is 63, which is a conservative default
which works with all bus topologies.  After two bus resets, all PHYs
switch their gap count back to 63.

A phy adopts a gap count other than 63 if it receives a PHY configuration
packet with respective parameters.  Such a configuration packet is
broadcast and received by all PHYs, hence all PHYs adopt the same value.

If all hardware and firmware complies with the standard, different gap
counts on the same bus can only happen if a PHY is newly connected to a
bus, if the formerly present PHYs had a gap count different from 63, and
if the act of connecting the new PHY results in less than 2 bus resets in
sequence.  This is quite unlikely.

If a Bus Manager node is present on the bus, then this node shall watch
all gap counts after each bus reset.  If gap counts differ between nodes,
the Bus Manager shall issue a bus reset in order to equalize gap counts.

As it happens, Linux firewire-core implements Bus Manager (most of it),
including this cross-comparison of gap counts.

Either we have a bug in our implementation which prevents this gap count
equalization from working as intended.  Or the Linux node is not Bus
Manager on your bus, and the node which is Bus Manager in your situation
neglects to check and equalize gap counts.

You can learn which node is Bus Manager by sending a quadlet read request
to the BUS_MANAGER_ID register of the IRM node.  The register address is
ffff'f000'021c.  IRM node is the node with the highest physical ID of all
nodes with c = contender bit set in their selfID packet.  In the example
of your log, the remote node ffc1 is IRM in both generations.  The lowest
6 bits of the 32 bits wide BUS_MANAGER_ID register contain the physical
ID of the Bus Manager.  A value of 0x3f means that there is no Bus Manager
elected.

Note, with gap counts being initially different, it could happen that the
Linux node succeeds to write its own physical ID into the IRM's
BUS_MANAGER_ID register, but does not get a response due to bus
arbitration malfunctioning, hence does not know that it became Bus
Manager, hence does not perform Bus Manager duties even though its node ID
went into that register.
-- 
Stefan Richter
-=====-====- --== =--==
http://arcgraph.de/sr/



