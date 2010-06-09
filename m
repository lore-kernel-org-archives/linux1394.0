References: <D2C66C68-3E2B-4E6A-8CE5-0DFE489EB0CB@etit.tu-chemnitz.de>
In-Reply-To: <D2C66C68-3E2B-4E6A-8CE5-0DFE489EB0CB@etit.tu-chemnitz.de>
Mime-Version: 1.0 (Apple Message framework v1078)
Message-Id: <897588E5-1CE0-47B0-9112-80729E9D62C7@etit.tu-chemnitz.de>
From: =?iso-8859-1?Q?Sebastian_Sch=FCppel?=
	<sebastian.schueppel@etit.tu-chemnitz.de>
Subject: Re: send_phy_packet
Date: Wed, 9 Jun 2010 13:54:23 +0200
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Sebastian_Sch=FCppel?= <sebastian.schueppel@etit.tu-chemnitz.de>
Cc: linux1394-devel@lists.sourceforge.net


Am 09.06.2010 um 13:46 schrieb Sebastian Sch=FCppel:

> Hi everybody,
>=20
> we currently working on a project were we need to send phy packet so I we=
nt ahead and tried my best, since this is the first submit to a linux kerne=
l module. Here is the code (comments are welcome):=20
>=20
...


and the corresponding changes in libraw



Signed-off-by: Sebastian Sch=FCppel <sebastian.schueppel@etit.tu-chemnitz.de>
---
 src/fw.c |   15 +++++++++++++--
 1 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/src/fw.c b/src/fw.c
index 7277253..687abc3 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -932,8 +932,19 @@ int fw_wake_up(fw_handle_t handle)
=20
 int fw_phy_packet_write (fw_handle_t handle, quadlet_t data)
 {
-	errno =3D ENOSYS;
-	return -1;
+	//errno =3D ENOSYS;
+	struct fw_cdev_send_phy_packet packet;
+	int ioctl_nr =3D FW_CDEV_IOC_SEND_PHY_PACKET;
+	int fd, retval;
+
+	fd =3D handle->ioctl_fd;
+=09
+	memset(&packet, 0, sizeof(packet));
+	packet.data =3D data;
+	packet.generation =3D handle->generation;
+
+	return ioctl(fd, ioctl_nr, &packet);
+=09
 }
=20
 int
--=20
1.7.0.4




