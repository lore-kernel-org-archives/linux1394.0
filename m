Message-ID: <4417098F.1050609@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: kernel 2.6.12.4 CSR_BROADCAST_CHANNEL problem
References: <B24387D33D980A478A2BE113479D3D46C2CF40@SERVER-FILE-4>
In-Reply-To: <B24387D33D980A478A2BE113479D3D46C2CF40@SERVER-FILE-4>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 14 10:25:04 2006
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Matthias_H=E4nel?= <mhaenel@baumeroptronic.de>
Cc: linux1394-devel@lists.sourceforge.net

Matthias H=E4nel wrote:
> we are facing a serious problem on a system that runs with kernel 2.6.12.=
4.=20
> Actually, the problem occures in case of a CSR_BROADCAST_CHANNEL=20
> command followed by the FORCE_ROOT phy packet. The behaviour on the
> bus seems to be correct but the PC doesn't response to any write-
> or read request from our devices but it sends writeblockreq, writereq=20
> and readreq's.

Do you mean you have a Linux PC a some other devices; the Linux PC acts=20
as IRM, and after it did, the Linux PC is unable to process incoming=20
asynchronous requests?

Or is one of the external devices acting as IRM and thereby shutting the=20
Linux PC up?

> In other words the receive "channel" (channel is of course
> the wrong terminology) is blocked in some way.

It might be the Asynchronous Receive DMA context program.

> I assume it has something to do with the problem that's described and=20
> fixed by this patch from Stefan:
> http://marc.theaimsgroup.com/?l=3Dlinux1394-devel&m=3D113370052624172&w=
=3D2
>=20
> The patch seems to be integrated in 2.6.15, as well. Probably it's worth
> a try?

Of course the patch works around bugs of some non-Linux devices, not of=20
the Linux host itself.

> The device that's not responding in this case is a fully ieee1394a=20
> compliant device ( Texas Instruments tsb43xxx ohci controller ).

Which type is it exactly?

> Did anybody see a similar behaviour in the past? I have never seen a
> problem like that in 2.6.9 or earlier.

A diff of nodemgr.c between 2.6.9 and 2.6.12 does not show changes to=20
the IRM code. Maybe its something below that or something entirely=20
different.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D- --=3D=3D -=3D=3D=3D-
http://arcgraph.de/sr/



