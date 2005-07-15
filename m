Message-ID: <42D84138.9080509@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 1394b Fiber Optic
References: <20050713142931.GK32480@kalle.ardoe.net> <42D5B8DC.4080008@s5r6.in-berlin.de> <20050714101511.GO32480@kalle.ardoe.net> <42D6CCED.1060903@s5r6.in-berlin.de> <20050715121943.GA26787@kalle.ardoe.net> <42D83EFF.7040700@s5r6.in-berlin.de>
In-Reply-To: <42D83EFF.7040700@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 15 16:06:42 2005
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Hakan Ardo <hakan@debian.org>

I wrote:
> PHYs must reply at a deadline of
> 0.06...0.44=B5s after reception of a remote access packet.
[...]
> (If a buffer is used, the re-calculation of the speed map could be
> deferred to when all necessary negotiated_speed fields were read. But I
> don't think that's wise because if one PHY does not reply as expected,
> we risk to run big portions of the bus or the entire bus at S100 all the
> time. I hope repeated re-calculation of the speed map is not too costly.)

Or we could schedule re-calculation of the speed map at a time when all
remote access packet have arrived || _should_ have arrived according to
the above mentioned deadline.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-=3D -=3D=3D=3D =3D----
http://arcgraph.de/sr/



