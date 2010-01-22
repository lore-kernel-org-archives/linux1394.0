Message-ID: <4B595BEB.7000700@s5r6.in-berlin.de>
Date: Fri, 22 Jan 2010 09:03:55 +0100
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
In-Reply-To: <alpine.DEB.1.10.1001212327390.923@org-pc51.fy.chalmers.se>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?H=E5kan_Johansson?= <f96hajo@chalmers.se>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Pieter Palmers <pieterp@joow.be>

H=E5kan Johansson wrote:
>> -    cycle_time =3D reg_read(ohci, OHCI1394_IsochronousCycleTimer);
>> -    bus_time =3D ((u64)atomic_read(&ohci->bus_seconds) << 32) | cycle_t=
ime;
>=20
>> +    bus_time =3D ((u64)atomic_read(&ohci->bus_seconds) << 32) | c2;
>=20
> When the cycle timer wraps, there is a chance that bus_seconds was not
> updated yet and the returned bus_time therefore momentarily goes 128 s
> backwards in time.

Good point.

...
> Fix could perhaps be to keep another variable cycle_time_for_bus_seconds
> which tells for which cycle_time bus_seconds was incremented, and if the
> new cycle_time < cycle_time_for_bus_seconds, then 1 has to be added to
> bus_seconds.
>=20
> Not tested:  On a SMP(?) system, it is perhaps also possible that the
> PCI read happens just before a wrap, then another CPU does the
> atomic_inc(&ohci->bus_seconds) in response to an interrupt, and finally
> the read PCI value is anded with atomic_read(&ohci->bus_seconds) of the
> new value, resulting in a time 128 s in the future?  Some locking
> required here?

Since ohci_get_bus_time() is executed with preemption off and local IRQs
off (i.e. is executed quickly) --- while the timer wrap interval is 64
seconds --- a fix may actually be possible without an extra variable and
cycle timer register read in the cycle64Seconds IRQ handler, and without
locks.

One other thing:  ohci->bus_seconds is incremented every 64 seconds, but
prepended to cycle_time which contains 7 bits of cycleSeconds.  Don't we
have one bit duplicated here?

(If so, then this one bit overlap would actually be instrumental to fix
the bug that you pointed out.)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- ---=3D =3D-=3D=3D-
http://arcgraph.de/sr/



