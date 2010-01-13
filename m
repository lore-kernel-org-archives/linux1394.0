Message-ID: <4B4E4D73.5060100@s5r6.in-berlin.de>
Date: Wed, 13 Jan 2010 23:47:15 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 2.6.32.2, kernel panic in: fwnet_write_complete
References: <574312453.20100114002526@gmail.com>
In-Reply-To: <574312453.20100114002526@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?0JjQu9GM0Y8g0JHQsNGB0LjQvQ==?= <basinilya@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

=D0=98=D0=BB=D1=8C=D1=8F =D0=91=D0=B0=D1=81=D0=B8=D0=BD wrote:
> Hi. I run Archlinux x86, kernel 2.6.32.2-2 is from it's repo.
> The system falls to kernel panic when I copy lots of files (10Gb)
> from laptop with rsync or other progs via firewire. This happens in
> 90% cases within 1 minute of copying.
> Moving mouse or hitting keys on the keyboard make kernel panic sooner.
> lesser MTU value has no effect.
> I had no kernel panic yet with "-maxcpus=3D1" boot option.
>=20
> cpu is C2D E6550
> --------------------
> # lspci
> ...
> 04:03.0 FireWire (IEEE 1394): Agere Systems FW322/323 (rev 70)
> --------------------
>=20
> traces look like this (see the screenshot: http://www.postimage.org/image=
.php?v=3DPq1AO6Dr ):
> --------------------
> ...
> Call Trace:
>  [<xxxxxxxx>] ? ip_rcv_finish+0xeb/0x390
>  [<xxxxxxxx>] ? close_transaction+0xda/0xf0 [firewire_core]
>  [<xxxxxxxx>] ? handle_at_packet+0xa1/0x100 [firewire_ohci]
> ...
> EIP: [<xxxxxxxx>] fwnet_write_complete+0x2c/0x160 [firewire_net] SS:ESP 0=
068:f7079e40
> ...
> --------------------

This is a very useful report, thanks.

Since you say you already tried a lower MTU, then I presume you tested
already something less than 1024, right?  I.e. the link fragmentation
code is not exercised here.  (This question is only relevant if your
peer node's controller is a CardBus card.  If it is an onboard
controller or PCI card or ExpressCard, there is no link fragmentation
going on already with the default MTU.)

The first possible race condition that comes to my mind is this one:

1. fwnet_send_packet submits the outgoing request with fw_send_request.
2. The OHCI AT-req interrupt and tasklet fire before fwnet_send_packet
   proceeds to list_add_tail.
3. fwnet_write_complete/ fwnet_transmit_packet_done calls list_del,
   but the ptask->pt_link list head still points to nowhere sensible.
   Crash in list_del.

On an uniprocessor system, this race cannot happen because both
fwnet_send_packet and fwnet_write_complete are performed in soft IRQ
context.  (One is the networking soft IRQ, the other the bottom half the
controller's IRQ handler =3D a tasklet.)  Hence, fwnet_write_complete
cannot start before fwnet_send_packet finishes on uniprocessor, but they
can run in parallel on multiprocessor.

If you move the mouse or hit the keyboard, you keep other interrupt
sources active which increases the likelihood that fwnet_send_packet is
not finished when fwnet_write_complete begins its work.

(Admittedly, I don't understand anything more of kernel crash dumps than
just the function trace.  So maybe somebody else who understands more of
this could have a look at the screenshot.)

=D0=98=D0=BB=D1=8C=D1=8F, are you familiar with kernel builds from source? =
 If yes, what if
you add

	INIT_LIST_HEAD(&ptask->pt_link);

in fwnet_tx above its call to fwnet_send_packet?
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- ---=3D -=3D=3D-=3D
http://arcgraph.de/sr/



