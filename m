Date: Thu, 19 Jun 2014 15:58:26 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Long bus reset leaves handle inconsistent
Message-ID: <20140619155826.658f555a@kant>
In-Reply-To: <1721561403111366@web10h.yandex.ru>
References: <1721561403111366@web10h.yandex.ru>
Mime-Version: 1.0
Content-Type: text/plain; charset="koi8-r"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?koi8-r?B?7MHSyc/Oz9cg5MHOycnM?= <lariondan@yandex.ru>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On Jun 18 =EC=C1=D2=C9=CF=CE=CF=D7 =E4=C1=CE=C9=C9=CC wrote:
> I have a serious problem with libraw1394. Here is what I do:
>=20
> 1) Connect one device to the ieee1394 card, wait until a
>    /dev/fw1 file appears.
> 2) Create handle, open port. Everything works.
> 3) Perform a short reset. handle_device_event is called with
>    FW_CDEV_EVENT_BUS_RESET 2 times:
[...]
> As you can see, everything is fine. raw1394_bandwidth_modify and
> raw1394_channel_modify also work. Now things are going to get worse.
>=20
> 4) Unplug the device. A long bus reset occurs. handle_device_event
>    is called with FW_CDEV_EVENT_BUS_RESET just once:
[...]
> It then gets a EPOLLHUP and loses the device #0. Everything looks
> good, but if you call raw1394_bandwidth_modify or
> raw1394_channel_modify, the ioctl in iso_resource_modify function
> fails with errno 9 (EBADF). I have no idea why. Maybe the
> fwhandle->ioctl_fd file descriptor is invalid at this point?
>=20
> Now things are going to get REALLY bad.
>=20
> 5) Plug the device back in. Another long bus reset occurs.
>    handle_device_event is called with FW_CDEV_EVENT_BUS_RESET
>    4 times:
[...]
> And that's all! As you can see, the device is not added to the
> nodes[0], which makes it inaccessible. Any access attempt to the
> node #0 will fail, since handle->nodes[65472 & 0x3f] equals -1,
> which yields -RCODE_NO_ACK. Also, raw1394_bandwidth_modify and
> raw1394_channel_modify still fail with errno 9, EBADF.
[...]

Preliminary answer:
It is quite possible that this part of libraw1394 is still very buggy.
On the other hand, you should check two important points to be sure:

1.  Does your user (or the user's group) have rw access to all /dev/fw*
files that the application is going to actually need to work with?

The default is that udev enables rw access for "video" group for most AV/C
and IIDC devices, and for "audio" group for audio devices that are
supported by FFADO drivers if FFADO is installed; but all other devices
including the local nodes remain accessible only to the root user.

One curious aspect here is that applications that work with AV/C or IIDC
or audio devices occasionally also need to have traffic with the local
node, namely if the local node is Isochronous Resource Manager node.
However, these special accesses are possible by ioctls via the /dev/fw* of
the video or audio node too, alternatively to ioctls via the local
node's /dev/fw*.

2.  Is the device unplugging and replugging really working correctly at
the lowest levels?  Please do
$ sudo dd of=3D/sys/module/firewire_ohci/parameters/debug <<< 2
$ sudo tail -f /var/log/messages
and then unplug and replug the device and watch out for kernel messages.
The debug flag 2 will cause firewire-ohci to print out all
self-identification packets.  Also check
$ ls -l /dev/fw* /sys/bus/firewire/devices
before and after the replug.  Note though that /dev/fw* can disappear from
the filesystem even before the last user process closed a previously
used /dev/fw*, i.e. applications may have a stale view of /dev/fw* after
they opened them.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D=3D- -=3D=3D- =3D--=3D=3D
http://arcgraph.de/sr/



