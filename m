Message-ID: <4B657E74.6030203@s5r6.in-berlin.de>
Date: Sun, 31 Jan 2010 13:58:28 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire_core: giving up on config rom for node id ffc1
References: <1998963037.20100130151128@gmail.com>
In-Reply-To: <1998963037.20100130151128@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?0JjQu9GM0Y8g0JHQsNGB0LjQvQ==?= <basinilya@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

=D0=98=D0=BB=D1=8C=D1=8F =D0=91=D0=B0=D1=81=D0=B8=D0=BD wrote:
> Hello again. very often (but not always) I get in dmesg:
>  firewire_ohci: isochronous cycle inconsistent

This is not an issue --- at least not for node discovery and
asynchronous applications like firewire-net.  It especially happens when
the topology of the bus changes thus that the Cycle Master role is
transferred to a different node.  The Cycle Master function is important
for isochronous I/O, i.e. video and audio streams.

I tend to think we should remove the log message and just rely on the
IRQ event debug logging feature to see "cycle inconsistent" events when
necessary.

> or
>  firewire_core: giving up on config rom for node id ffc1
> and the only solution is to reboot and try again.
>=20
> If I get these messages, I also get "Destination host
> unreachable" when try to ping or connect to the laptop.
[...]
> # lspci
> ...
> 04:03.0 FireWire (IEEE 1394): Agere Systems FW322/323 (rev 70)
> --------------------
> The laptop has Windows XP and doesn't display the vendor and model of
> 1394 adaptor, just some standard driver.
> With Knoppix:
> # lspci
> ...
> 0a:01.0 FireWire (IEEE 1394): Ricoh Co Ltd Unknown device 0832

[...]
> 2010-01-30 14:33:26 firewire_ohci: Added fw-ohci device 0000:04:03.0, OHC=
I version 1.0
> 2010-01-30 14:33:26 firewire_ohci: IRQ 00000010 AR_req
> 2010-01-30 14:33:26 firewire_ohci: AR evt_bus_reset, generation 15
> 2010-01-30 14:33:26 firewire_ohci: IRQ 00010000 selfID
> 2010-01-30 14:33:26 firewire_ohci: 2 selfIDs, generation 15, local node I=
D ffc0
> 2010-01-30 14:33:26 firewire_ohci: selfID 0: 807f8892, phy 0 [p-.] S400 g=
c=3D63 +0W Lci
> 2010-01-30 14:33:26 firewire_ohci: selfID 0: 817f88c0, phy 1 [c..] S400 g=
c=3D63 +0W Lc

A seemingly successful self ID complete event.  Remote node, i.e. the
Windows XP laptop, is root node and Isochronous Resource Manager (IRM,
here with node ID ffc1).

> 2010-01-30 14:33:26 firewire_ohci: IRQ 00200000 cycle64Seconds
> 2010-01-30 14:33:26 firewire_ohci: IRQ 00000001 AT_req
> 2010-01-30 14:33:26 firewire_ohci: AT spd 0 tl 00, ffc0 -> ffc1, ack_pend=
ing , Lk req, fffff000021c 8,2
> 2010-01-30 14:33:26 firewire_ohci: IRQ 00000020 AR_resp
> 2010-01-30 14:33:26 firewire_ohci: AR spd 0 tl 00, ffc1 -> ffc0, ack_comp=
lete, Lk resp 4,2

core-card.c::fw_card_bm_work() successfully performed a lock transaction
to the IRM's Bus Manager Id register.  The contents of the response
isn't logged (because payload logging is not implemented for this
transaction type) hence it is unclear whether the remote node or the
local node is now Bus Manager.

If the remote node is Bus Manager, then it is important to note that it
did not lower the gap count below the safe default of 63.  (See self ID
complete event above.)  If the local node is bus manager, it does not
change the gap count yet or change the root node because it first needs
to finish reading the config ROM (if present) of the root node.

> 2010-01-30 14:33:26 firewire_core: created device fw0: GUID 0011d800017a5=
dd7, S400

The local node read its own configuration ROM (happens without
interrupts at the controller) and created its own device representation.

> 2010-01-30 14:33:26 firewire_ohci: IRQ 00000001 AT_req
> 2010-01-30 14:33:26 firewire_ohci: AT spd 0 tl 17, ffc0 -> ffc1, ack_pend=
ing , QR req, fffff0000400
> 2010-01-30 14:33:26 firewire_ohci: IRQ 00000020 AR_resp
> 2010-01-30 14:33:26 firewire_ohci: AR spd 0 tl 17, ffc1 -> ffc0, ack_comp=
lete, QR resp =3D 0404583d
> 2010-01-30 14:33:26 firewire_ohci: IRQ 00000001 AT_req
> 2010-01-30 14:33:26 firewire_ohci: AT spd 0 tl 18, ffc0 -> ffc1, ack_pend=
ing , QR req, fffff0000404
> 2010-01-30 14:33:26 firewire_ohci: IRQ 00000020 AR_resp
> 2010-01-30 14:33:26 firewire_ohci: AR spd 0 tl 18, ffc1 -> ffc0, ack_comp=
lete, QR resp =3D 31333934
> 2010-01-30 14:33:26 firewire_ohci: IRQ 00000001 AT_req
> 2010-01-30 14:33:26 firewire_ohci: AT spd 0 tl 19, ffc0 -> ffc1, ack_pend=
ing , QR req, fffff0000408
> 2010-01-30 14:33:26 firewire_ohci: IRQ 00000020 AR_resp
> 2010-01-30 14:33:26 firewire_ohci: AR spd 0 tl 19, ffc1 -> ffc0, ack_comp=
lete, QR resp =3D f000a002
> 2010-01-30 14:33:26 firewire_ohci: IRQ 00000001 AT_req
> 2010-01-30 14:33:26 firewire_ohci: AT spd 0 tl 1a, ffc0 -> ffc1, ack_pend=
ing , QR req, fffff000040c
> 2010-01-30 14:33:26 firewire_ohci: IRQ 00000020 AR_resp
> 2010-01-30 14:33:26 firewire_ohci: AR spd 0 tl 1a, ffc1 -> ffc0, ack_comp=
lete, QR resp =3D 200b1044
> 2010-01-30 14:33:26 firewire_ohci: IRQ 00000001 AT_req
> 2010-01-30 14:33:26 firewire_ohci: AT spd 0 tl 1b, ffc0 -> ffc1, ack_pend=
ing , QR req, fffff0000410
> 2010-01-30 14:33:26 firewire_ohci: IRQ 00000020 AR_resp
> 2010-01-30 14:33:26 firewire_ohci: AR spd 0 tl 1b, ffc1 -> ffc0, ack_comp=
lete, QR resp =3D 06e40a00
> 2010-01-30 14:33:26 firewire_ohci: IRQ 00000001 AT_req
> 2010-01-30 14:33:26 firewire_ohci: AT spd 2 tl 1c, ffc0 -> ffc1, evt_miss=
ing_ack, QR req, fffff0000414

This traffic is from core-device.c::read_bus_info_block().  The first 5
quadlets from the remote node's configuration ROM, i.e. the ROM header
and the bus info block, are read successfully.  The attempt to read the
6th quadlet, i.e. the start of the config ROM's root directory, fails
though.  The remote node's PHY does not even send an ACK to the request
subaction; there is also no response subaction coming in from the remote
node's link layer controller.

There are two important differences between the first 5 quadlets versus
the 6th and subsequent quadlets:

  1. The remote node's OHCI 1394 link layer generates quadlet read
     responses for the first 5 quadlets based on certain OHCI register
     contents, while it generates read responses to subsequent quadlets
     based on physical DMA to a config ROM image that the remote node's
     OS needs to have placed in RAM before it enables the OHCI's link.

  2. Linux' firewire-core reads the first 5 quadlets at the lowest
     possible speed (S100, logged as "spd 0") because this happens
     before the remote node's link speed is known.  (In case of 1394b
     beta connections, also the PHY speeds are not known at that point,
     but in this particular point there are only 1394a PHYs with known
     PHY speed S400, logged as S400 in the self ID event and as "spd 2"
     in AT and AR events.
     If PHY speeds are known and the remote node's link_spd field in
     its bus info block is at least as high as maximum possible speed
     that depends on the PHY speeds on the path to remote node and on
     the local node's link speed, then firewire-core proceeds to read
     the rest of the remote node's config ROM at this maximum possible
     speed.  Here: S400.
     In other cases, read_bus_info_block() would determine the actual
     possible speed by trial-and-error before it reads the rest of the
     config ROM.

If 1. is the error source, then either the Ricoh controller is buggy or
defective or Windows XP's OHCI 1394 driver is buggy.

If 2. is the error source, then the bus is electrically unreliable. I.e.
one or both of the two nodes' PHYs or/and the cable do not meet the
requirements of the IEEE 1394a physical layer specification.

In either case, there is ultimately nothing that firewire-core could do
to effectively work around it.  And needless to say, if firewire-core
cannot perform transactions with the remote node, firewire-net cannot
either.

> 2010-01-30 14:33:29 firewire_ohci: IRQ 00000001 AT_req
> 2010-01-30 14:33:29 firewire_ohci: AT spd 0 tl 1d, ffc0 -> ffc1, ack_pend=
ing , QR req, fffff0000400
> 2010-01-30 14:33:29 firewire_ohci: IRQ 00000020 AR_resp
> 2010-01-30 14:33:29 firewire_ohci: AR spd 0 tl 1d, ffc1 -> ffc0, ack_comp=
lete, QR resp =3D 0404583d
[...]
> 2010-01-30 14:33:29 firewire_ohci: AT spd 2 tl 22, ffc0 -> ffc1, evt_miss=
ing_ack, QR req, fffff0000414

firewire-core attempts the same again three seconds later, but fails in
the same way again.

[...]
> 2010-01-30 14:33:32 firewire_ohci: AT spd 2 tl 28, ffc0 -> ffc1, evt_miss=
ing_ack, QR req, fffff0000414
[...]
> 2010-01-30 14:33:35 firewire_ohci: AT spd 2 tl 2e, ffc0 -> ffc1, evt_miss=
ing_ack, QR req, fffff0000414
[...]
> 2010-01-30 14:33:50 firewire_ohci: AT spd 2 tl 0c, ffc0 -> ffc1, evt_miss=
ing_ack, QR req, fffff0000414
[...]
> 2010-01-30 14:33:53 firewire_ohci: AT spd 2 tl 12, ffc0 -> ffc1, evt_miss=
ing_ack, QR req, fffff0000414
[...]
> 2010-01-30 14:33:56 firewire_ohci: AT spd 2 tl 18, ffc0 -> ffc1, evt_miss=
ing_ack, QR req, fffff0000414
> 2010-01-30 14:33:56 firewire_core: giving up on config rom for node id ff=
c1

There are several more retries in 3 seconds intervals, all fail identically.

> 2010-01-30 14:33:56 firewire_ohci: IRQ 00000001 AT_req
> 2010-01-30 14:33:56 firewire_ohci: AT spd 0 tl 19, ffc0 -> ffc1, ack_pend=
ing , Lk req, fffff000021c 8,2
> 2010-01-30 14:33:56 firewire_ohci: IRQ 00000020 AR_resp
> 2010-01-30 14:33:56 firewire_ohci: AR spd 0 tl 19, ffc1 -> ffc0, ack_comp=
lete, Lk resp 4,2

Now that the root node was probed (unsuccessfully though),
core-card.c::fw_card_bm_work() attempts to register the local node as
Bus Manager.  The lock transaction is successful.  The fact that no gap
count optimization follows with a respective following self ID complete
event indicates that the Windows XP node had already registered itself
as Bus Manager.

However, I had always thought that Windows XP's IEEE 1394 driver
implement gap count optimization.  Either it doesn't in the particular
version that you run --- in that case, this is immaterial to the faiure
you are seeing except that evt_missing_ack on sub-par hardware is more
likely to happen if the gap count is optimized, i.e. decreased from the
default 63 --- or the XP driver is stuck and does not do what it is
meant to do.

If you are curious, you can find out whether Windows XP would normally
lower the gap count if you do the following when you have a _successful_
connection to the Windows notebook:
# modprobe -r firewire-ohci
# modprobe firewire-ohci debug=3D2
This logs only the self ID complete events, including which node issued
the last bus reset (indicated by the trailing "i" character in the self
ID log) and what gap counts were set before the last bus reset.  If the
gap count falls from 63 to 5 or something else and the "i" is at the
remote node's self ID packet at that event, then Windows XP acted as Bus
Manager and performed gap count optimization. --- However, that extra
information would perhaps only shed a little more light on the error
source but would not substantially contribute to a solution.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- ---=3D =3D=3D=3D=3D=3D
http://arcgraph.de/sr/



