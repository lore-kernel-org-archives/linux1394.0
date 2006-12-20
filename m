Message-ID: <458913AC.7080300@s5r6.in-berlin.de>
Date: Wed, 20 Dec 2006 11:42:52 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 0/4] New firewire stack - updated patches
References: <20061220005822.GB11746@devserv.devel.redhat.com>
In-Reply-To: <20061220005822.GB11746@devserv.devel.redhat.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Kristian H=F8gsberg wrote:
...
> to sum up the changes:
>=20
>  - Got rid of bitfields.
>=20
>  - Tested on ppc, ppc64 x86-64 and x86.
>=20
>  - ioctl interface tested on 32-bit userspace / 64-bit kernels.
>=20
>  - ASCIIfied sources.
>=20
>  - Incorporated Jeff Garziks comments.
>=20
>  - Updated to work with the new workqueue API changes.
>=20
>  - Moved subsystem to drivers/firewire from drivers/fw.
>=20
> plus a number of bug fixes.

Congrats. WRT the 1st, 3rd, and 5th item you are now ahead of mainline's
stack. :-)

> As mentioned last time, the stack still lacks isochronous receive
> functionality to be on par with the old stack, feature-wise.  This is
> the one remaining piece of feature work kernel-side.  When that is
> done, I have a couple of TODO items in user space:

Actually there are also eth1394 and pcilynx to be pulled over. Eth1394
should be quite easy to do for anybody after iso reception is settled in
your stack. Pcilynx could follow depending on developer interest. It's
increasingly rare hardware and the few old machines which have it can be
cheaply upgraded to OHCI (which performs better for SBP-2 anyway).

>  - Make a libraw1394 compatibility library

Consider using libraw1394 right from the start of this porting project.
If there is only one libraw1394 (which works with raw1394 and with
fw-device-cdev), enthusiasts might have an easier time to test your stack.

>  - Port libdv1394 to new isochronous API.
>=20
> which will allow us to move most user space applications to the new
> stack.
...

--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D- =3D=3D-- =3D-=3D--
http://arcgraph.de/sr/



