Message-ID: <4FD8F9AE.6090602@gmail.com>
Date: Wed, 13 Jun 2012 22:35:58 +0200
From: cyril <cyril42e@gmail.com>
MIME-Version: 1.0
Subject: Yet another firewire_ohci: Register access failure
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sf.net>
To: linux1394-devel@lists.sf.net

Hi,

I saw several threads on this mailing list about this error, but
apparently the problems were not exactly the same, and I haven't
understood if it has been solved or not.

I have this problem when trying to use a firewire camera, on a Dell
Precision M4600 with O2 Micro firewire card. My current kernel is
3.3.5-gentoo x86-64, but I also tried with 3.4.1-vanilla and
3.0.6-gentoo and there was the same problem. Funny thing is that it was
working with 3.0.6-gentoo before, but I had to recompile it to be able
to start the X server so maybe it changed something else.

Here is exactly what happens in dmesg when I'm trying to use the camera :

[    7.293867] firewire_ohci: Added fw-ohci device 0000:0b:00.0, OHCI
v1.10, 8 IR + 8 IT contexts, quirks 0x10
[    7.794274] firewire_core: created device fw0: GUID 00d31701344fc000,
S400

plugging the cable

[  403.490494] firewire_ohci: Register access failure - please notify
linux1394-devel@lists.sf.net

modprobe -r firewire_ohci; modprobe -r firewire_core; modprobe -r crc_itu_t;

[  449.748465] firewire_ohci: Removed fw-ohci device.

modprobe firewire_ohci

[  461.176585] firewire_ohci: Register access failure - please notify
linux1394-devel@lists.sf.net
[  461.176608] firewire_ohci: Added fw-ohci device 0000:0b:00.0, OHCI
v1.10, 8 IR + 8 IT contexts, quirks 0x10
[  461.677032] firewire_core: created device fw0: GUID 00d31701344fc000,
S400

And the lspci entry for the firewire card:

0b:00.0 FireWire (IEEE 1394) [0c00]: O2 Micro, Inc. OZ600 1394a-2000
Controller [1217:11f7] (rev 05) (prog-if 10 [OHCI])
        Subsystem: Dell Device [1028:04a3]
        Flags: bus master, fast devsel, latency 0, IRQ 19
        Memory at dd130000 (32-bit, non-prefetchable) [size=3D4K]
        Capabilities: [a0] Power Management version 3
        Capabilities: [48] MSI: Enable- Count=3D1/1 Maskable+ 64bit+
        Capabilities: [80] Express Endpoint, MSI 00
        Capabilities: [100] Virtual Channel
        Capabilities: [200] Advanced Error Reporting
        Kernel driver in use: firewire_ohci
        Kernel modules: firewire-ohci


Is there a patch that I could try?
Do you know why it wouldn't work with the same kernel version it was
working before?

Thank you for your help
Cyril


