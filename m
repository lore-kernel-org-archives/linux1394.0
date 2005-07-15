Message-ID: <42D83EFF.7040700@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 1394b Fiber Optic
References: <20050713142931.GK32480@kalle.ardoe.net> <42D5B8DC.4080008@s5r6.in-berlin.de> <20050714101511.GO32480@kalle.ardoe.net> <42D6CCED.1060903@s5r6.in-berlin.de> <20050715121943.GA26787@kalle.ardoe.net>
In-Reply-To: <20050715121943.GA26787@kalle.ardoe.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 15 15:58:36 2005
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Hakan Ardo <hakan@debian.org>

(I removed linux1394-user from the recipients.)

Hakan Ardo wrote:
> I patched the ieee1394 driver to never use more than 400MBit/s, and now I
> can access my camera! But I would realy want a better solution so maybe y=
ou
> could point me to some specs of those "PHY port registers", and where in =
the
> driver they should be red, and I'll have a try at ticking this problem of
> your todo-list.

1.) How to support 1394b PHYs properly

As already discussed by Manfred and Kristian, there are different ways
to solve it. You just took the shortest route that works for you. The
cleanest solution that will work for all will probably be to initially
assume S100 for 1394b self-IDs, then read the PHY register and update
the speed map.

As soon as somebody implemented the standards compliant procedure we
can either enable it always, or disable it and provide a module load
parameter to enable it. The latter choice could keep thing smooth for
users of S800 equipment.

I will omit the problem of nodes with link speed < PHY speed in this
post since its solution would be a bit different.


2.) The spec

1394b table 16-4: self-ID packet fields
field 'sp' =3D PHY_SPEED: The value 3 means that speed capabilities are
reported in PHY port registers. A PHY that complies with 1394b always
puts this value into its self-ID.

1394a clause 4.3.4: PHY packets
64 bits sized packets, are always sent at S100

1394a clause 4.3.4.4.2: format of remote access packet
for requests to read a PHY register

1394a clause 4.3.4.4.3: format remote reply packet
For responses to remote access packets. PHYs must reply at a deadline of
0.06...0.44=B5s after reception of a remote access packet.

Unlike normal asynchronous requests and responses, remote access packets
and corresponding remote reply packets do not constitute true
transactions. They lack transaction labels.

1394b clause 15.1: PHY register map
Note: The max_speed field at address 0x3 as described in 1394a clause 5B.1
(the speed that the PHY supports globally) is no longer used by 1394b
PHYs. The speeds of all (connected and active) ports have to be read one
after another from the port status page.

1394b clause 15.1.1: port status page
Contains three speed entries for each port: cable_speed =3D capability of
the attached cable (requires some hardware means to determine this);
max_port_speed =3D speed at which the port is allowed to operate in Beta
mode (the new signaling scheme of 1394b); negotiated_speed =3D maximum
speed negotiated between this PHY and the other PHY connected to this port.
We could take negotiated_speed.

Notify me if you need further information.


3.) Overview of the drivers

You probably know that we have
  - low level (ohci1394, pcilynx), interfaces with the hardware;
  - mid level (ieee1394), a layer inbetween with transaction management,
    partial bus management, association of devices with high level
    drivers;
  - high level (raw1394 universal driver and protocol drivers like
    video1394, sbp2, eth1394).

The necessary changes will not affect high level except that high level
cannot assume anymore that the speed map won't change some time after a
bus reset was completed. I don't know if such an assumption was made
anywhere though, or whether software in or above high level ever cares
about the speed map at all.

The mid level needs to be extended for the stepwise computation of the
speed map.

The API between low level and mid level needs to be extended by a means to
pass PHY packets up from low to mid level, and the two low level drivers
have to feed this interface.


4.) Possible implementation

ieee1394_core.c: Add a handler for received remote reply packets and
export its symbol, similar to the hpsb_selfid_received() and
hpsb_selfid_complete() handlers. Or instead of a new handler, extend
hpsb_packet_received().

ohci1394.c: In dma_rcv_tasklet(), call ieee1394_core's new or extended
handler for PHY packets.

pcilynx.c: I don't know how PCILynx could pass up PHY packets. Maybe it
already does so when it calls hpsb_packet_received()?

In build_speed_map(), assume S100 for all PHYs which have a PHY_SPEED
of 0x3 in their self-ID.

Send as much remote access packets as needed to read the negotiated_speed
of _one_ port at each cable hop that was affected by the 0x3 =3D S100
assumption. I am not sure right now what the best place is to emit the
remote access packets.

In the new handler for received PHY packets (only remote reply packets
for now), re-calculate the speed map as soon as a remote reply packet
arrives. I don't know if this requires a buffer of all negotiated_speed
values that were gathered so far after the last bus reset. _If_ a buffer
is required, its size should match the number of cable hops that end in
one or two 1394b ports. The buffer should be (de- and re-)allocated in
build_speed_map().

(If a buffer is used, the re-calculation of the speed map could be
deferred to when all necessary negotiated_speed fields were read. But I
don't think that's wise because if one PHY does not reply as expected,
we risk to run big portions of the bus or the entire bus at S100 all the
time. I hope repeated re-calculation of the speed map is not too costly.)


Still inclined to implement this?  :-)

(And I thought the 1394b amendment didn't impose many new requirements
on software, only on hardware...)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-=3D -=3D=3D=3D =3D----
http://arcgraph.de/sr/



