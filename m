Message-ID: <4B59A60E.1020606@s5r6.in-berlin.de>
Date: Fri, 22 Jan 2010 14:20:14 +0100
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
	<4B595BEB.7000700@s5r6.in-berlin.de>
	<alpine.DEB.1.10.1001221121310.22769@org-pc51.fy.chalmers.se>
In-Reply-To: <alpine.DEB.1.10.1001221121310.22769@org-pc51.fy.chalmers.se>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?H=E5kan_Johansson?= <f96hajo@chalmers.se>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Pieter Palmers <pieterp@joow.be>

H=E5kan Johansson wrote:
>> Since ohci_get_bus_time() is executed with preemption off and local IRQs
>> off (i.e. is executed quickly) --- while the timer wrap interval is 64
>> seconds --- a fix may actually be possible without an extra variable and
>> cycle timer register read in the cycle64Seconds IRQ handler, and without
>> locks.
>=20
> Regarding preemption and IRQs off, I can see this in ioctl_get_cycle_time=
r=20
> where get_bus_time is called, but not directly in handle_registers (of=20
> core-transaction.c).  I suppose this in turn is called as address_callbac=
k=20
> in handle_exclusive_region_request and handle_fcp_region_request where th=
e=20
> second disables interrupts, but then I start to get lost on how one=20
> gets there...

You are absolutely right.  I forgot that fw-cdev wasn't the only user of
card->driver->get_bus_time.  No problem though, now that you pointed it
out we can get this right.  :-)

[ioctl_get_cycle_timer is process context but disables preemption and
local IRQs in order to read bus time and local time
quasi-simultaneously.  handle_registers is called from the AR-req
tasklet via handle_exclusive_region_request with no locks held, i.e. in
soft IRQ context which can be preempted by IRQs.]
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- ---=3D =3D-=3D=3D-
http://arcgraph.de/sr/



