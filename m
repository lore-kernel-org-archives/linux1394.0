From: David Ramos <daramos@stanford.edu>
Content-Type: multipart/mixed;
	boundary="Apple-Mail=_6F977597-1A79-42D6-9DC3-46F22D2FDE62"
Subject: [PATCH] drivers/firewire: fix use/leak of uninitialized stack memory
	in dispatch_ioctl()
Date: Mon, 10 Nov 2014 14:19:39 -0800
Message-Id: <55D28623-C1C7-47D2-9638-0B8FD0733C48@stanford.edu>
Mime-Version: 1.0 (Mac OS X Mail 7.2 \(1874\))
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--Apple-Mail=_6F977597-1A79-42D6-9DC3-46F22D2FDE62
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

This patch fixes an uninitialized memory use/leak bug discovered by our UC-=
KLEE tool in the 3.16.3 kernel.

The offending code in dispatch_ioctl (drivers/firewire/core-cdev.c) is as f=
ollows:

1629        union ioctl_arg buffer;
...
1635        if (_IOC_TYPE(cmd) !=3D '#' ||
1636            _IOC_NR(cmd) >=3D ARRAY_SIZE(ioctl_handlers) ||
1637            _IOC_SIZE(cmd) > sizeof(buffer))
1638                return -ENOTTY;
1639
1640        if (_IOC_DIR(cmd) =3D=3D _IOC_READ)
1641                memset(&buffer, 0, _IOC_SIZE(cmd));
1642
1643        if (_IOC_DIR(cmd) & _IOC_WRITE)
1644                if (copy_from_user(&buffer, arg, _IOC_SIZE(cmd)))
1645                        return -EFAULT;
1646
1647        ret =3D ioctl_handlers[_IOC_NR(cmd)](client, &buffer);

If a user carefully crafts an ioctl command such that _IOC_DIR(cmd) =3D=3D =
0, 'buffer' is left uninitialized. Each of the ioctl_handlers then accesses=
 the pre-existing stack values, which will cause unpredictable behavior.

This patch checks for an invalid cmd and rejects it with -ENOTTY.

Thanks,
-David


--Apple-Mail=_6F977597-1A79-42D6-9DC3-46F22D2FDE62
Content-Disposition: attachment;
	filename=drivers-firewire-core-cdev-dispatch_ioctl.patch
Content-Type: application/octet-stream;
	name="drivers-firewire-core-cdev-dispatch_ioctl.patch"
Content-Transfer-Encoding: 7bit

diff --git a/drivers/firewire/core-cdev.c b/drivers/firewire/core-cdev.c
index d7d5c8a..0ef7e69 100644
--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -1632,7 +1632,8 @@ static int dispatch_ioctl(struct client *client,
 	if (fw_device_is_shutdown(client->device))
 		return -ENODEV;
 
-	if (_IOC_TYPE(cmd) != '#' ||
+	if (_IOC_DIR(cmd) == _IOC_NONE ||
+	    _IOC_TYPE(cmd) != '#' ||
 	    _IOC_NR(cmd) >= ARRAY_SIZE(ioctl_handlers) ||
 	    _IOC_SIZE(cmd) > sizeof(buffer))
 		return -ENOTTY;

--Apple-Mail=_6F977597-1A79-42D6-9DC3-46F22D2FDE62--




