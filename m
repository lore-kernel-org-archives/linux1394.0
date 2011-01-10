Date: Mon, 10 Jan 2011 22:46:20 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Sending time over serial cable and firewire
Message-ID: <20110110224620.2dfd5698@stein>
In-Reply-To: <4D2B2CF7.30602@ladisch.de>
References: <alpine.DEB.1.10.1101081743540.9876@org-pc51.fy.chalmers.se>
	<4D2B0AFE.8090400@ladisch.de> <20110110161014.7e3014c1@stein>
	<4D2B2CF7.30602@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, chrony-dev@chrony.tuxfamily.org

On Jan 10 Clemens Ladisch wrote:
> Stefan Richter wrote:
> > Other methods to propagate the channel number or to avoid having to use=
 a
> > channel number could be:
> > ...
> > Let the transmitter write IEC 61883-1 FCP request datagrams to the
> > FCP_REQUEST register on each listener or on each potential listener.
> > These requests need to be unicast write requests and they must not look
> > like AV/C requests.
>=20
> There is a vendor-specific AV/C request (00).

Sure.  Though in this use case, IMO a frame with CTS =3D 0xe =3D vendor
specific command set would be better.

The payload would have to start with a quadlet containing 0xe?######, in
which ? can be arbitrary and ###### should ideally be an OUI (OUI-24) that
was registered at IEEE RAC.

The alternative that Clemens points out, a VENDOR-DEPENDENT AV/C command,
would have to start with the six bytes 0x0!!!00######, in which !!! should
be 0ff in this particular use case and ###### should again be an OUI.

Since neither H=C3=A5kan nor Chalmers have a registered OUI yet and probably
won't going to register one, H=C3=A5kan should borrow a currently unregiste=
red
OUI at a high value that IEEE RAC hopefully don't hand out to
another organization anytime soon.

> Making broadcast writes to the FCP_COMMAND register is explicitly
> allowed by the spec.

Oh, indeed.  (IEC 61883-1 which defines FCP_COMMAND says nothing about it,
but the AV/C Digital Interface Command Set specification defines FCP
transactions in which the command request's destination ID is the
broadcast ID.)

> > However, all these methods are surely overengineered.
>=20
> Broadcasting and listening for an AV/C request would be less effort than
> doing this with iso packets.

The protocol becomes simpler, as does the talker implementation.  The
talker then just sends write requests.  The listeners need to be changed
to listen to FCP_COMMAND.  This is done with raw1394_set_fcp_handler
+ raw1394_start_fcp_listen in case of <libraw1394/raw1394.h> clients, and
with FW_CDEV_IOC_ALLOCATE ioctl() and subsequent read() (if desired,
together with poll or epoll) in case of <linux/firewire-cdev.h> clients.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D=3D ---=3D -=3D-=3D-
http://arcgraph.de/sr/



