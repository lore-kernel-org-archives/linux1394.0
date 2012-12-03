Date: Mon, 3 Dec 2012 23:58:34 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Changes to the FireWire kernel drivers in Linux 3.7
Message-ID: <20121203235834.7a11da53@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

Hi all,

linux 3.7, currently available as -rc8 and soon to be finally released,
contains the following changes to the IEEE 1394 subsystem:

firewire-core:
  - cdev ioctl ABI:  On 64-bit architectures, the kernel wrote 4 bytes too
    many to non-zero fw_cdev_get_info.bus_reset.  This could corrupt user
    memory in case of x86-32 userland on x86-64 kernel.  This was fixed
    also in kernel 3.6.3, 3.5.7.1, 3.4.15, 3.2.32, 3.0.47.
  - Seed the random number generator with GUIDs of FireWire nodes.  The
    purpose is not to add entropy but to achieve different seeds on
    different machines.
  - internal optimization concerning address handlers

firewire-ohci:
  - More complete TI TSB41BA3D support.  (Properly read the local
    selfID0.i bit.  TSB41BA3D is a rarely used 1394b S400=CE=B2 phy.)

sbp-target:
  - minor fixes=20

Enjoy.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-- =3D=3D-- ---=3D=3D
http://arcgraph.de/sr/



