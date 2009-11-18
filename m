Message-ID: <4B047CB7.2080503@s5r6.in-berlin.de>
Date: Thu, 19 Nov 2009 00:01:11 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Power class
References: <86E72443588AAFD0AA697B70@[10.169.6.155]>
In-Reply-To: <86E72443588AAFD0AA697B70@[10.169.6.155]>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kenneth Porter <shiva@sewingwitch.com>
Cc: linux1394-devel@lists.sourceforge.net

Kenneth Porter wrote:
> Is there any way to know the power class and requirements requested by a=
=20
> device? I don't see that info in sysfs.

It can only be obtained from the topology map (to be read at the bus
manager or at the local node).

> I'm designing a small embedded computer that will use a TI XIO2213B=20
> PCIe-based host chip, and I need to know how to set the initial power cla=
ss=20
> bits on the chip's strap pins. It looks like I probably want power class =
0=20
> or 4, but this is a system where all the nodes are hard-cabled together=20
> with CAT5 in a closed box and all are powered from a common backplane, so=
=20
> there's no power on the bus at all. I just want to make sure I don't=20
> confuse any power manager code in the kernel.

There is no power management code in the kernel, neither in ieee1394=B9
nor in firewire-core.  Two reasons:

  - The power class reported in self IDs are often very wrong.  This can
    be observed across all kinds of devices, even Apple host computers.
    Link power management by the bus manager as described in IEEE
    1394:2008 clause 8.4.4.4 simply cannot work in practice due to this
    very common hardware bug.

  - As far as I have seen, bus powered devices like 2.5" HDDs, IIDC
    cameras, or audio interfaces always power their link, even if they
    require more than 3 Watts (the limit before link-on according to
    IEEE 1394:2008 clause 9.4.1, furthermore 16.3.2.1 and 16.3.3.1).

=B9)  Well, there is a routine in ieee1394 nodemgr which broadcasts a
resume packet when bringing up a card, to wake up a suspended PHY of
certain set top boxes.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D--=3D =3D-=3D=3D =3D--=3D-
http://arcgraph.de/sr/



