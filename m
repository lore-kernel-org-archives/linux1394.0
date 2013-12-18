Date: Wed, 18 Dec 2013 16:06:57 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Race condition between fw_device_init/fw_device_shutdown
Message-ID: <20131218160657.5db3e432@stein>
In-Reply-To: <c664e63df60d2716b9757f6c771865e6@gatzka.org>
References: <c664e63df60d2716b9757f6c771865e6@gatzka.org>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com
Cc: linux1394-devel@lists.sourceforge.net

On Dec 18 Stephan Gatzka wrote:
> I discovered a new race condition in core-device between=20
> fw_device_shutdown and fw_device_init.

I have yet to review your analysis in detail.

[...]
> In my opinion a lot of complexity in this device code comes from=20
> reviving "nearly dead" devices. What is the reason for this reviving? Is=
=20
> a device shutdown followed by a new creation of a device really that=20
> costly?

Yes, it is really that costly:  Not doing so can for example mean the loss
of a mounted filesystem on an SBP-2 device.

There are fundamentally two cases in which a device removal and subsequent
addition on a topological level must be hidden from the application level:

  A. If we have more than one bus reset between any two self-ID-complete
     events, we have no other choice but to discard the entire topology
     data from the previous self-ID-complete event.  Analysis of the
     topology differences from before and after more than one bus reset
     leads to nowhere.

     In this case we actually cannot know whether the respective node
     really went away and (maybe) came back on the topological level.
     This is however the only safe assumption to be made.

  B. Even in a series of bus reset and self-ID-complete events in a nice
     and simple 1 : 1 order, it can happen that we receive topology data
     which clearly shows that a device was removed from the bus, and that
     another node or the same node was was added shortly later.  Yet
     purely physically, the device was never removed during the whole
     time.  This happens when certain repeaters change power state from
     self power to bus power or vice versa,=C2=B9 or even when certain
     repeaters change port connection state (IOW something is plugged in
     or out of that repeater, by which I mean something other than the
     device that needs to be re-discovered).=C2=B2  Such things are nowhere
     described in any specification, at least not explicitly.  But they
     happen in practice and need to be handled.

  =C2=B9) e.g. seen with a HDD enclosure which acts as SBP node and repeate=
r on
     self power and as repeater on bus power (Macpower Igloo)

  =C2=B2) e.g. seen with a TSB41LV06A based repeater (Belkin 6-port hub)

As I hinted, occasions of type A or B _must_ look like bus generation
change to storage applications (especially filesystems), not like a loss of
connection.  Most other kinds of applications are less critical in this
regard but should be treated in the same manner if possible.

[...]
> Hopefully this "function pointer exchange" happens atomically...

Read and write accesses of a pointer are always atomic accesses.  At least
that was what I was told.  There should be a guarantee about this in the C
language specification, which I neglected to obtain for myself so far.

(On the other hand, atomicity of the pointer access in itself is not
sufficient for correctness as soon as order relative to other accesses
plays a role.)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-=3D =3D=3D-- =3D--=3D-
http://arcgraph.de/sr/



