Message-ID: <c195ebf70605221505w108bda80l3fa4f73d2db7e6fc@mail.gmail.com>
From: "sean darcy" <seandarcy2@gmail.com>
Subject: 1394 on radeon; driver doesn't work with udev
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 22 15:06:08 2006
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I have a radeon 8500dv which has a firewire port on it. The drivers find it:

dmesg | grep 1394
ieee1394: Initialized config rom entry `ip1394'
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=3D[193]
MMIO=3D[f5000000-f50007ff]  Max Packet=3D[2048]  IR/IT contexts=3D[8/8]
ieee1394: Host added: ID:BUS[0-00:1023]  GUID[0006bb0016051a55]

raw1394 is not loaded, but:

lsmod | grep 1394
ohci1394               71961  0
ieee1394              411865  1 ohci1394

And udev finds the entries for the device:

udevtrigger --verbose | grep 1394
/sys/bus/ieee1394/devices/0006bb0016051a55-0
/sys/bus/ieee1394/devices/0006bb0016051a55
/sys/bus/ieee1394/devices/fw-host0
/sys/class/ieee1394/0006bb0016051a55-0
/sys/class/ieee1394_node/0006bb0016051a55
/sys/class/ieee1394_host/fw-host0

but it generates no /dev entries for dv1394 or raw1394. The reason is
that none of these /sys directories contain a "dev" file containing
the MAJOR  MINOR numbers. I originally posted to the udev list, but
they suggested it was a driver issue.

This is odd, since the drivers play nicely with udev on another mobo
that has a 1394 port directly on the board.

sean



