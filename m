References: <D2C66C68-3E2B-4E6A-8CE5-0DFE489EB0CB@etit.tu-chemnitz.de>
	<4C1029C0.5070105@s5r6.in-berlin.de>
In-Reply-To: <4C1029C0.5070105@s5r6.in-berlin.de>
Mime-Version: 1.0 (Apple Message framework v1078)
Message-Id: <DFCE798B-3196-4474-AAAC-D38A51FCE729@etit.tu-chemnitz.de>
From: =?iso-8859-1?Q?Sebastian_Sch=FCppel?=
	<sebastian.schueppel@etit.tu-chemnitz.de>
Subject: Re: send_phy_packet
Date: Sat, 12 Jun 2010 17:57:04 +0200
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:

> Sebastian Sch=FCppel wrote:
>> we currently working on a project were we need to send phy packet
>=20
> Can you describe for what purposes you are going to transmit PHY
> packets?  Surely not for a unit architecture initiator driver or target
> driver, also evidently not for VersaPHY transactions.  Is this for
> hardware bring-up, or experiments with bus management, or...?

We do some bus management experiments. Also further on in our project we wa=
nt to guaranty that a certain device in the network becomes bus root. Thus =
we need to send phy config packets.

>> so I went ahead and tried my best, since this is the first submit to
>> a linux kernel module. Here is the code (comments are welcome):=20
>=20
> a) You implemented it in the most straight-forward way:  To block in
> ioctl() until the PHY packet went out to the wire.  I wonder if the API
> should be non-blocking though like FW_CDEV_IOC_SEND_REQUEST and the
> other two send-request type ioctls.  Well, maybe not for simplicity's sak=
e.
>=20
> b) Something like
>=20
> +	phy_config_packet.header[0] =3D data[0];
> +	phy_config_packet.header[1] =3D data[1];
> ...
> +struct fw_cdev_send_phy_packet {
> +  __u32 data[2];
> +  __u32 generation;
> +};
>=20
> would be more versatile than
>=20
>> +	phy_config_packet.header[0] =3D data;
>> +	phy_config_packet.header[1] =3D ~data;
> ...
>> +struct fw_cdev_send_phy_packet {
>> +  __u32 data;
>> +  __u32 generation;
>> +};
>=20
> because VersaPHY packets use the second quadlet for extra data, not for
> the inverse of the first quadlet.

Didn't know about VersaPHY packets.=20

According to 16.3.2 in the 2008 standard:
These PHY packets all consist of 64 bits, with the second 32 bits being the=
 logical inverse of the first 32 bits ...

Well I guess then this is only true for 'Phy config packets', Link-on Packe=
ts and Self-ID packets. The only thing the current standard mentions about =
VersaPHY is that the PHY packet identifier bits '11' are reserved for Versa=
PHY, thats it.=20


>=20
> c) I wonder how this fits into the one-device-file-per-node model of the
> character device file interface of firewire-core and the device security
> policies that rely on this model.  We cannot add this without further
> consideration and some security measures.

Well I don't think I have enough experience in this arena to be able to com=
ment on security issues ...=20

-Sebastian


