Message-Id: <200402011253.i11Cqw6k006203@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: raw1394 bandwidth allocation
In-Reply-To: <401CEEC8.40704@informatik.uni-bremen.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  1 04:54:01 2004
Content-Type: TEXT/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On  1 Feb, Arne Caspari wrote:
> Stefan Richter wrote:
>> Plain Linux is no real time OS. It is very propable but still not
>> guaranteed that the kernel handles a bus reset within 1s, is it?
>=20
> Well, If Linux would not be able to respond to an interrupt within 1=20
> second, it wouldn=B4t be very usefull, would it?

If any user space program for a latency-restricted application,
sitting on top of whatever operating system, is unable to fulfil
the restrictions --- one or both of the program or the OS are not
useful for this kind of application. ;-)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-- --=3D- ----=3D
http://arcgraph.de/sr/




