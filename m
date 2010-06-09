Message-ID: <4C1029C0.5070105@s5r6.in-berlin.de>
Date: Thu, 10 Jun 2010 01:54:40 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: send_phy_packet
References: <D2C66C68-3E2B-4E6A-8CE5-0DFE489EB0CB@etit.tu-chemnitz.de>
In-Reply-To: <D2C66C68-3E2B-4E6A-8CE5-0DFE489EB0CB@etit.tu-chemnitz.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Sebastian_Sch=FCppel?= <sebastian.schueppel@etit.tu-chemnitz.de>
Cc: linux1394-devel@lists.sourceforge.net

Sebastian Sch=FCppel wrote:
> we currently working on a project were we need to send phy packet

Can you describe for what purposes you are going to transmit PHY
packets?  Surely not for a unit architecture initiator driver or target
driver, also evidently not for VersaPHY transactions.  Is this for
hardware bring-up, or experiments with bus management, or...?

> so I went ahead and tried my best, since this is the first submit to
> a linux kernel module. Here is the code (comments are welcome):=20

a) You implemented it in the most straight-forward way:  To block in
ioctl() until the PHY packet went out to the wire.  I wonder if the API
should be non-blocking though like FW_CDEV_IOC_SEND_REQUEST and the
other two send-request type ioctls.  Well, maybe not for simplicity's sake.

b) Something like

+	phy_config_packet.header[0] =3D data[0];
+	phy_config_packet.header[1] =3D data[1];
...
+struct fw_cdev_send_phy_packet {
+  __u32 data[2];
+  __u32 generation;
+};

would be more versatile than

> +	phy_config_packet.header[0] =3D data;
> +	phy_config_packet.header[1] =3D ~data;
...
> +struct fw_cdev_send_phy_packet {
> +  __u32 data;
> +  __u32 generation;
> +};

because VersaPHY packets use the second quadlet for extra data, not for
the inverse of the first quadlet.

c) I wonder how this fits into the one-device-file-per-node model of the
character device file interface of firewire-core and the device security
policies that rely on this model.  We cannot add this without further
consideration and some security measures.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- -=3D=3D- -=3D-=3D-
http://arcgraph.de/sr/



