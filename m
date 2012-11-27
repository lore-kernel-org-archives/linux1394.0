Date: Wed, 28 Nov 2012 00:58:46 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH v2 1/1] staging: fwserial: Add TTY-over-Firewire serial
	driver
Message-ID: <20121128005846.0f1d4d5e@stein>
In-Reply-To: <1354041196.3284.121.camel@thor>
References: <1350565015.23730.4.camel@thor>
	<cover.1351817601.git.peter@hurleysoftware.com>
	<55547e779e65e6865f18d537ef1a42191a4b7e46.1351817601.git.peter@hurleysoftware.com>
	<20121113003338.6aafd7c8@stein> <1352834072.16401.100.camel@thor>
	<20121114022522.633a44d4@stein> <1354041196.3284.121.camel@thor>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: devel@driverdev.osuosl.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, linux1394-devel@lists.sourceforge.net, Alan Cox <alan@localhost>

On Nov 27 Peter Hurley wrote:
> > > Currently, firewire-net sets an arbitrary address handler length of
> > > 4096. This works because the largest AR packet size the current
> > > firewire-ohci driver handles is 4096 (value of MAX_ASYNC_PAYLOAD) +
> > > header/trailer. Note that firewire-ohci does not limit card->max_rece=
ive
> > > to this value.
> > >=20
> > > So if the ohci driver changes to handle 8K+ AR packets and the hardwa=
re
> > > supports it, these address handler windows will be too small.=20=20
> >=20
> > While the IEEE 1394:2008 link layer specification (section 6) provides =
for
> > asynchronous packet payloads of up to 16384 bytes (table 6-4), the IEEE
> > 1394 beta mode port specification (section 13) only allows up to 4096
> > bytes (table 16-18).  And alpha mode is of course limited to 2048 bytes.
> >=20
> > So, asynchronous packet payloads greater than 4096 bytes are out of sco=
pe
> > of the current revision of IEEE 1394.=20=20
>=20
> You should look at this 1394ta.org video
> http://www.youtube.com/watch?v=3DxVXNvXHNQTY of DAP Technologies S1600
> OHCI controllers running S1600 cameras using beta cables.

I don't know the details of their implementation, but I suppose they conform
with the 1394 beta mode port specification.  Which in turn means that their
S1600 solution (and by extrapolation, their S3200 prototypes) comply with a
maximum asynchronous packet payload of 4096 bytes.  Citing IEEE 1394-2008:

>>>
	Table 16-18=E2=80=94=E2=80=94=E2=80=94Maximum payload size for Beta data p=
ackets
 Data rate | Maximum asynchronous payload size | Maximum isochronous payload
           |              (bytes)              |           (bytes)
 ----------+-----------------------------------+----------------------------
    S100   |                 512               |             1024
    S200   |                1024               |             2048
    S400   |                2048               |             4096
    S800   |                4096               |             8192
    S1600  |                4096               |            16384
    S3200  |                4096               |            32768
<<<

(Alpha mode payload limits are the same as the S100...S400 subset of beta m=
ode.
In IEEE 1394b-2002, the table number is 16-3.)

You can of course define registers (or better termed: buffers) which are la=
rger
than what can be atomically read or written, or atomically compared-swapped;
IOW which are larger than what can be accessed in a single transaction, if =
such
registers or buffers are useful.  But if you particularly need a register w=
hich
is just large enough to accommodate the largest possible inbound block write
transaction which complies with IEEE 1394, and you don't know the peer's
capability and the speeds of all intermediary cable hops, then
fw_card.max_receive is the number that you need.  Or you ignore the cards a=
ctual
capability and just allocate 4096 bytes.

OHCIs that you can buy offer fw_card.max_receive of 1024, or 2048, or 4096 =
bytes.
1024 bytes is the limit of many but not all 1394a S400 CardBus cards.

[Issues of transaction retries and possible loss at session termination to =
be
left to another reply at another time.]
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-- =3D-=3D=3D =3D=3D-=3D=3D
http://arcgraph.de/sr/



