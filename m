Message-ID: <4C0DEA77.1030808@s5r6.in-berlin.de>
Date: Tue, 08 Jun 2010 09:00:07 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] GET_REQUEST_INFO ioctl
References: <20100607213205.GA1109@redhat.com>
	<4C0D7B33.6070700@s5r6.in-berlin.de>
	<20100608023240.GA31028@redhat.com>
In-Reply-To: <20100608023240.GA31028@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> On Tue, Jun 08, 2010 at 01:05:23AM +0200, Stefan Richter wrote:
>> The response fix and the new ioctl should be committed separately.
>> (That's a hint to the committer, but also a hint to the author.)
>=20
> They can't really be separated, because GET_REQUEST_INFO and the wrong
> card fix need the same data.

The ioctl requires the fix, but the fix doesn't require the ioctl.

>> Why fw_cdev_get_request_info.speed field?  The client can't do anything
>> useful with it, can it?
>=20
> Because it's there?  Some clients might be curious, and if we don't
> return it, the only way to find out would be by turring on ohci
> debugging and scanning the log files.

But the client can't do anything with the request-received speed.

Granted, there is this in SBP-2:  "The speed at which the block write
request to the MANAGEMENT_AGENT register is received shall determine the
speed used by the target for all subsequent requests to read the
initiator=E2=80=99s configuration ROM, fetch ORB=E2=80=99s from initiator m=
emory or
store status at the initiator=E2=80=99s status_FIFO."  However, to implement
this in a target driver on juju, we would have to extend the API to let
clients specify the speed of outbound requests.  But there is actually
no need to have anything like that; this paragraph is only in the spec
so that targets do not have to implement bus speed analysis like in
core-topology.c plus core-device.c.

So, client's cannot do anything with the request-received speed, nor do
they want to do anything with it AFAICS.

This is different from the speed from FW_CDEV_IOC_GET_SPEED which is the
maximum possible speed that the PHYs and links support and is there for
clients to figure out maximum isochrononous speeds.  Granted, 99.9% of
the time the request-received speed is going to be the same as
FW_CDEV_IOC_GET_SPEED's speed, but it is not necessarily the same; the
former is a lower bound of the latter if the core works correctly.

(FW_CDEV_IOC_GET_SPEED is mostly useful to controller-type applications
though, not so much or probably not at all to target-type clients.)

>> Why destination_node_id?  It is also seen as
>> fw_cdev_get_info.bus_reset->local_node_id of the get-info ioctl when the
>> remote node's device file is looked up.  Or if you already have that
>> file open, it is in its last bus reset event.
>=20
> Ditto.  We can find out what our local node_id should be, but not that
> the request was actually sent to.

The client /does/ fully well know to which node ID the request was sent,
it doesn't have to find out --- except in case of write requests which
may be unicast or broadcast.  OK, there we have *one* thing for which
destination_node_id is useful and required:  A client may have to
distinguish between unicast write requests and broadcast write requests.

>>>From SBP-2:  "The registers defined in 6.3 and 6.4 [i.e.
Management_Agent and command block agent registers] shall ignore
broadcast write requests."  The reception of broadcast write requests to
Management_Agent from initiator look-alikes and of broadcast writes to
block agent registers from logged-in initiators is a rather silly border
case though; it wouldn't be a big deal if a target would not comply to
the spec in this regard.  Still, I tend to think now that this broadcast
write issue is reason enough to put destination_node_id into the event
indeed.

[...hook into inbound_transaction_resource lifetime...]
>> OK, looks simple enough.  But I will check how that looks like if an
>> event rather than an ioctl is used.
>=20
> You mean change the request_event structure?  With an ABI bump?  We
> could do that too.  I was thinking that adding a new ioctl puts the
> overhead on applications who want the additional data, and allows
> older binaries to work without requiring a recompile or anything.

I think of addition of an alternative request event (which is a superset
of fw_cdev_event_request) together with ABI bump.  Clients which want to
receive the alternative event need to declare themselves to be
implementers of the new ABI version via fw_cdev_get_info.version.  Else
clients will continue to get only the old event.  This is necessary to
stay compatible with current libraw1394, notably its FCP reception.

Or the kernel continues to generate fw_cdev_event_request but inserts an
additional auxiliary event immediately before or after it.  But that
sounds sillier.

No matter what we do --- new ioctl, new alternative event, new
additional event --- the resulting ABI will look somewhat crufty. That's
just a consequence of fw_cdev_event_request simply having a design flaw
from the outset.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- -=3D=3D- -=3D---
http://arcgraph.de/sr/



