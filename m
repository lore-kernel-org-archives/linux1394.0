Date: Fri, 25 Jul 2014 16:59:05 +0200
From: Remy Bruno <remy-fw@remy.trinnov.com>
Subject: VT6315 Initialization
Message-ID: <20140725145905.GA13582@trinnov.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Hi,

The VT6315 saga is not finished yet... New problem with new (probably
very bad) solution.

Indeed I had the surprise this week to discover that from time to time
the VT6315 does not get initialized correctly with the new firewire stack on
some motherboards (MSI 1800I in this case, but we had also problems with
Intel DH61DL).

When it does not work, the kernel quickly says "firewire_core
0000:02:00.0: giving up on refresh of device fw1: timeout", and then no
firewire communication is possible with the device.

The conditions under which the problem occurs are not clear and I
discovered that it depends on the kernel options: I had one kernel in
debug mode (debug config options) that worked perfectly in 100% of the
boots, and the same kernel without debuging options didn't work in
almost 100% of the boots. However, this depends on the boots: I can get
good boots and bad boots.

By further investigating, I finally found that the same kernel with the same
config works fine with OHCI driver param_debug set to 0xc
(OHCI_PARAM_DEBUG_BUSRESETS | OHCI_PARAM_DEBUG_IRQS) and works bad with
OHCI driver param_debug set to 0x8 (OHCI_PARAM_DEBUG_BUSRESETS).
Note that before doing this, I had modified the log_irqs() function so
that it logs only during 1.5s after the first IRQ occurs (ie it behaves
as if param_debug =3D 0 after 1.5s from the first IRQ occurrence), so I
don't get flooded.

By trying and measuring, I finally found out that adding a udelay()
inside of the irq_handler() during the first 1.5s from the first IRQ fixes =
the
issue (ie I add an udelay() only for the IRQs occuring less than
1.5s after the first one). 4us is not enough (sometimes good, but also
sometimes bad), 10us seems OK, 100us is OK, 1000us is OK too but here
the device complains about timeouts. So I have set the udelay() to 50us.
I will do several on/off cycles this week-end to validate that this fixes
the problem in 100% of the cases.

I don't know how we can find a better and more satisfying fix. I don't
know much (not to say any) of the OHCI initialization and firewire bus
resets and selfids that could be linked to the issue. FYI, I add some
logs below. Also note that we didn't have such a problem with the old
ieee1394 stack that we were using up to now.

Best regards,

Remy

PS: Here are some logs

Good-working kernel boot log:
2014/07/23-18:57:39.022 <5>firewire_ohci 0000:02:00.0: isochronous cycle in=
consistent
2014/07/23-18:57:39.022 <5>firewire_ohci 0000:02:00.0: added OHCI v1.10 dev=
ice as card 0, 4 IR + 8 IT contexts, quirks 0x11
2014/07/23-18:57:39.524 <5>firewire_core 0000:02:00.0: created device fw0: =
GUID 0011066600000009, S400
2014/07/23-18:57:39.570 <5>firewire_core 0000:02:00.0: created device fw1: =
GUID aede480400400634, S400
2014/07/23-18:57:39.572 <5>firewire_core 0000:02:00.0: phy config: new root=
=3Dffc1, gap_count=3D5
2014/07/23-18:57:39.572 <5>firewire_core 0000:02:00.0: IRM is not 1394a com=
pliant, making local node (ffc0) root
2014/07/23-18:57:39.572 <5>firewire_core 0000:02:00.0: phy config: new root=
=3Dffc0, gap_count=3D5

Badly-working kernel boot log:
2014/07/23-19:04:58.797 <5>firewire_ohci 0000:02:00.0: added OHCI v1.10 dev=
ice as card 0, 4 IR + 8 IT contexts, quirks 0x11
2014/07/23-19:04:58.797 <5>firewire_ohci 0000:02:00.0: isochronous cycle in=
consistent
2014/07/23-19:04:59.298 <5>firewire_core 0000:02:00.0: created device fw0: =
GUID 0011066600000009, S400
2014/07/23-19:04:59.346 <5>firewire_core 0000:02:00.0: created device fw1: =
GUID aede480400400634, S400
2014/07/23-19:04:59.348 <5>firewire_core 0000:02:00.0: phy config: new root=
=3Dffc1, gap_count=3D5
2014/07/23-19:04:59.348 <5>firewire_core 0000:02:00.0: IRM is not 1394a com=
pliant, making local node (ffc0) root
2014/07/23-19:04:59.348 <5>firewire_core 0000:02:00.0: phy config: new root=
=3Dffc0, gap_count=3D5
2014/07/23-19:04:59.598 <5>firewire_core 0000:02:00.0: phy config: new root=
=3Dffc1, gap_count=3D5
(...)
2014/07/23-19:05:51.997 <5>firewire_core 0000:02:00.0: giving up on refresh=
 of device fw1: timeout

BUT! Please note that I have got the opposite (ie 2 times "new root" result=
ing in
non-working boot and 3 times "new root" resulting in good-working boot), ev=
en though the
general rule seems to be that when I get 3 times "new root", the firewire c=
ommunication won't work.

The first, good-working sequence corresponds to the following IRQ sequence:
IRQ OHCI1394_cycleInconsistent
IRQ OHCI1394_RQPkt
IRQ OHCI1394_selfIDComplete
many times (about each ms) {
  IRQ OHCI1394_reqTxComplete
  IRQ OHCI1394_RSPkt
}
2 times {
  IRQ OHCI1394_reqTxComplete
  IRQ OHCI1394_RQPkt
  IRQ OHCI1394_selfIDComplete
}
many times {
  IRQ OHCI1394_reqTxComplete
  IRQ OHCI1394_RSPkt
} (probably communication from my app)

The second, badly-working sequence corresponds to the following IRQ sequenc=
e:
IRQ OHCI1394_RQPkt
IRQ OHCI1394_cycleInconsistent + OHCI1394_selfIDComplete
many times {
  OHCI1394_reqTxComplete
  OHCI1394_RSPkt
}
2 times {
  OHCI1394_reqTxComplete
  OHCI1394_RQPkt
  OHCI1394_selfIDComplete
}
1 time {
  OHCI1394_RQPkt
  OHCI1394_selfIDComplete
}
1 time {
  OHCI1394_reqTxComplete
  OHCI1394_RQPkt
  OHCI1394_selfIDComplete
}
OHCI1394_reqTxComplete
OHCI1394_reqTxComplete

Again, it is not clear at all whether this difference is the actual reason =
why it works or not. Also,
other boots sometimes showed busReset IRQs.

So after seeing that and not understanding really what happened, I chose an
iterative try-anything approach leading to the fact that the debuging messa=
ges changed the behaviour,
leading to the udelay() idea.

--=20
R=C3=A9my BRUNO
Trinnov Audio
remy.bruno@trinnov.com / http://www.trinnov.com
5 rue Edmond Michelet, 93360 Neuilly-Plaisance,  France
Tel: +33 (0)1 47 06 61 37
Mob: +33 (0)6 83 04 01 31



