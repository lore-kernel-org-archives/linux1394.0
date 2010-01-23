Message-ID: <4B5B18D6.9030101@s5r6.in-berlin.de>
Date: Sat, 23 Jan 2010 16:42:14 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: read_cycle_timer backwards for sub-cycle 0000, 0001
References: <alpine.DEB.1.10.0912302251280.19198@org-pc51.fy.chalmers.se>
	<4B3BE2B7.5030301@s5r6.in-berlin.de>
	<4B4AE827.8090205@s5r6.in-berlin.de>
	<alpine.DEB.1.10.1001112115100.4054@org-pc51.fy.chalmers.se>
	<4B541DE6.7070004@ladisch.de> <4B546B9E.5010509@s5r6.in-berlin.de>
	<4B56C59A.9090902@ladisch.de>
	<alpine.DEB.1.10.1001212327390.923@org-pc51.fy.chalmers.se>
	<4B595BEB.7000700@s5r6.in-berlin.de> <4B5976DF.4020301@ladisch.de>
	<alpine.DEB.1.10.1001221100570.22769@org-pc51.fy.chalmers.se>
	<alpine.DEB.1.10.1001231224320.23926@org-pc51.fy.chalmers.se>
In-Reply-To: <alpine.DEB.1.10.1001231224320.23926@org-pc51.fy.chalmers.se>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?H=E5kan_Johansson?= <f96hajo@chalmers.se>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Pieter Palmers <pieterp@joow.be>

H=E5kan Johansson wrote:
> The attached patch solves the problem with spurious -128 s bus_time
> readings when cycle_time wraps, by letting the lowest bit of bus_seconds
> overlap with the highest of cycle_time and handling the mismatch after
> wrap.  By doing the read of bus_seconds before the read of cycle_time,
> the possible issue related to another CPU handling the 64s cycle IRQ
> inbetween is also removed.
>=20
> Some notes (i.e. where I am not so sure):
>=20
> - it seemed enough to do the bus_seconds alignment inside
> bus_reset_tasklet also for the case with a newly loaded driver, i.e. not
> also in pci_probe.  Without this initial alignment, the -128 s shift
> happens on the first wrap if the driver was loaded in the 64-127 s
> interval.

This is because there is always at least one self ID complete event to
be handled at the end of the pci_probe.

Actually, bus_seconds needs to be aligned with the cycle time only
 1. when the fw_ohci instance starts up --- or more precisely, when the
    very first cycle start packet during the lifetime of the fw_ohci
    instance was received,
 2. when a cycleInconsistent event happened,
 3. when a bus manager wrote to our Bus_Time CSR (not implemented yet).

Your method to do it in bus_reset_tasklet(), i.e. after self ID complete
events, covers 1. and 2. under most circumstances but does not seem 100%
correct to me.

> - the alignment test inside irq_handler, i.e.
>=20
>                 if ((cycle_time >> 31) !=3D
> (atomic_read(&ohci->bus_seconds) & 1))
>                         atomic_inc(&ohci->bus_seconds);
>=20
> should in principle not be needed (no 64 s cycle irqs lost)...  I have
> tested also without it.

This part is definitely not needed.

[...]
> --- ../orig/linux-source-2.6.32/drivers/firewire/ohci.c	2010-01-10 06:18:=
08.000000000 +0100
> +++ drivers/firewire/ohci.c	2010-01-23 12:06:38.000000000 +0100
> @@ -1257,6 +1257,7 @@

Patches are more readable if diff's -p option is used.

[...]
> +	bus_seconds =3D atomic_read(&ohci->bus_seconds);
> +	smp_rmb();
>  	cycle_time =3D reg_read(ohci, OHCI1394_IsochronousCycleTimer);

As far as I understand, barrier() is sufficient here;  smp_rmb() would
be necessary if cycle_time was loaded from RAM and therefore could have
been prefetched in a different order than bus_seconds|cycle_time.

- - - - - - - - - - - - - - -

Anyway.  Here comes another radical idea how to deal with bus_seconds:

What if we simply remove all of the cycle64seconds and bus_seconds
related code from the stack?  The only consumer is --- and from what I
can tell, ever will be --- the Bus_Time CSR response handler.

IEEE 1394 says that read/write support of this CSR is mandatory for
cycle master capable nodes.  However, did anybody ever hear of anyone
requiring this register?

The ieee1394 driver implements read/write support of it but neither
ohci1394 nor pcilynx update it when Cycle_Time overflows.

firewire-core's read support (though currently buggy) is utterly useless
as long as there is
  - no write support in firewire-core,
  - no bus manager present which updates Bus_Time when the cycle master
    role is handed over to a different node.

While it is generally advisable to implement what the spec demands,
there also always has to be considered whether the implementation
efforts are really worth it.

BTW, the spec does not /require/ bus managers to set Bus_Time.  Hence,
applications simply cannot rely on useful contents in Bus_Time even if
they see a bus manager present on the bus.  So, this CSR seems pretty
useless to me.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- ---=3D =3D-=3D=3D=3D
http://arcgraph.de/sr/



