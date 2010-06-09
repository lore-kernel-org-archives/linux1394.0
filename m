Message-ID: <4C101F6F.7000408@s5r6.in-berlin.de>
Date: Thu, 10 Jun 2010 01:10:39 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: VersaPHY
References: <20100609193805.GA31950@rotezora.Speedport>
In-Reply-To: <20100609193805.GA31950@rotezora.Speedport>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Tara Lorenz <moochee@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

(added Cc: linux1394-devel)

Tara Lorenz wrote at linux1394-user:
> i am looking for VersaPHY support under linux.  During a web search no
> usefull results showed up.  I found no kernel driver within the
> linux1394 tree. As phy packet handling from userspace seems to have
> been neglected somewhat i doubt there is an userspace implementation
> now.
>=20
> Does anyone of you know better?  Or does anyone plan to start working
> on this?

On linux1394-devel or -user, nobody has asked or reported about VersaPHY
related work until now.

The older ieee1394 drivers are insufficient to support VersaPHY in so
far as they do not implement reception of PHY packets.  Only
transmission of PHY packets is in place; the only application program
which is currently known to use this facility is the low-level tool
firecontrol (formerly known as 1394commander).

The newer firewire drivers do not implement transmission or reception of
PHY packets.  It is not too hard to add transmission (from kernel space
drivers or userspace drivers), as has been shown by Sebastian Sch=FCppel
who coincidentally sent a straight-forward patch today which adds PHY
packet transmission via the <linux/firewire-cdev.h> userspace interface:
http://thread.gmane.org/gmane.linux.kernel.firewire.devel/14118
(This ioctl is not immediately suitable for transmission of VersaPHY
packets though because it assumes that quadlet1 =3D ~quadlet0.)

An implementation of reception of PHY packets may be not much more involved.

What's more, firewire-core is designed to create device representations
only of nodes that have an active link and a Configuration ROM in
general format.  IOW, PHY-only devices are currently not represented by
device instances in the kernel's driver core model.  However, maybe it
is not actually required to have VP-Device nodes represented as
firewire-core device instances.

Here is what I understood about VersaPHY so far:

The main point of the VersaPHY specification, i.e. to do away with all
of IEEE 1212 and with the IEEE 1394 transaction layer, is surely nice
for low-complexity devices.  But it appears also to be quite a burden to
multi-purpose implementations of the kind of Linux' IEEE 1394 software
stack:
  - Instead of/ alongside with IEEE 1212 registers, VersaPHY registers
    need to be supported.
  - Instead of/ alongside with node identification and unit
    identification by Configuration ROM, VP-Device identification and
    VP-Function identification by VP registers needs to be supported.
  - VP label space needs to be managed, labels need to be assigned.
  - Instead of/ alongside with IEEE 1212 transactions, VersaPHY
    transactions need to be supported.
  - Instead of/ alongside unit architectures (such as AV/C, IIDC,
    SBP-2/-3, RFC 2734 etc.), VP-Profiles need to be supported.

Generally, VersaPHY is both nice and a nightmare because it is IEEE 1394
with IEEE 1212 ripped out and replaced by something else that fulfills
the very same role, only differently and presumably simpler.  But IEEE
1212 does not sit on top of IEEE 1394, IEEE 1394 is an implementation of
IEEE 1212!

I think there are three approaches to designs of a Linux implementation
of VP-Controller:

  (a) firewire-core gains device management of VP-Devices and exposes
them to drivers (userspace or kernelspace) in a fashion that shares as
much of the API to regular IEEE 1212 based nodes as possible.  IOW
firewire-core attempts to let VP-Devices look like IEEE 1212 nodes,
VP-Functions like IEEE 1212 units, VersaPHY transactions like IEEE 1212
transactions.

  (b) firewire-core is only very minimally extended; VP-Device
management, VP transactions layer etc. is instead implemented in another
kernel driver which exposes an own interface to higher-level (userspace)
drivers.  However, considering that a VP-Device profile may involve data
streams (regular IEEE 1394 isochronous or asynchronous streams), this
approach is only recommendable if the streaming IO can be exposed via an
already established userspace interface like V4L2.

  (c) firewire-core's cdev interface is minimally extended for raw
VersaPHY packet transmission and raw VersaPHY packet reception.  All of
the rest of the VersaPHY driver/software stack (including device and
function discovery and re-discovery at bus resets, label management,
transactions etc.) is implemented in userspace.  IOW while IEEE
1212-based IEEE 1394 has core support in the kernel, VersaPHY-based IEEE
1394 only has raw IO support in the kernel but core support in a
separate stack in userspace.

To get started, (c) sounds best, with (b) or even (a) as future options.

Perhaps about the same could be said about design approaches to an
implementation of VP-Device on Linux.

PS:
Are there any VP-Device profile specifications available anywhere?
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- -=3D=3D- -=3D--=3D
http://arcgraph.de/sr/



