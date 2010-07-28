Message-ID: <4C4FE6D5.4050701@ladisch.de>
Date: Wed, 28 Jul 2010 10:14:13 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: multichannel isochronous reception
References: <4C4C1FE5.6060107@s5r6.in-berlin.de> <4C4D4433.3000604@ladisch.de>
	<tkrat.eacf53701807c008@s5r6.in-berlin.de>
	<4C4EB5BC.5070007@ladisch.de> <4C4ED7E3.5030500@s5r6.in-berlin.de>
In-Reply-To: <4C4ED7E3.5030500@s5r6.in-berlin.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Stefan Richter wrote:
> I understand it thus:
>=20
> a)  According to OHCI 1.0, it is anyone's guess when the hardware will
> generate an interrupt.

>>>From what I've heard, OHCI 1.1 was intended to just clarify OHCI 1.0 in
this regard.

> OHCI 1.1 clause 6.4.1 isoRcvIntEvent:
> "An interrupt shall be generated on behalf of an isochronous receive
> context in buffer-fill mode or dual-buffer mode if a packet completes
> and any of the buffers it spans have the i bits set to 2=E2=80=99b11 in t=
heir
> corresponding descriptor blocks."
>=20
> OHCI 1.1 clause 10.1.1 Buffer-Fill and Packet-per-Buffer Descriptors,
> table 10-1 INPUT_MORE/INPUT_LAST descriptor element summary:
> [i] "Interrupt control. Valid values are 2=E2=80=99b11 to generate an Iso=
chRx
> interrupt when the descriptor is completed (see section 6.1), or 2=E2=80=
=99b00
> for no interrupt. The descriptor is completed in buffer-fill when
> resCount is written zero by the Host Controller, and is completed for
> packet-per-buffer when the residual count is updated."
>=20
> b)  According to OHCI 1.1, the hardware generates an interrupt if i=3D3
> and either the latest packet fills up the buffer entirely, or --- more
> likely --- the latest packet starts in this buffer and spills over into
> the next.  In the latter case, we cannot safely read the latest packet
> yet, but we can read all packets that came before it.  ---  We receive
> more or other interrupts than this one if the hardware implementer
> ignored the new sentence in table 10-1 and interpreted the term "spans"
> in the new sentence in clause 6.4.1 in such a way that we hopefully get
> any interrupt at all. :-)
>=20
> [At least the descriptions of IR bufferFill and AR bufferFill are
> consistent.  But in AR, we don't listen to buffer interrupts but to
> packet interrupts.  IR only offers buffer interrupts.]

6.4.1 and 10.1.1 contradict each other.  It looks as if the writers
confused the per-packet and per-buffer AR interrupts and thought that
IR contexts would have two interrupts, too.

We could resolve this by assuming that interrupts are to be generated
in both cases (at the end of packets and at the end of buffers), but we
cannot rely on the chip makers to interpret this in the same way.

>>  * This event is sent in multichannel contexts (context type
>>  * %FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL) when the controller has co=
mpleted
>>  * one or more packets and any of the &fw_cdev_iso_packet buffer chunks =
they
>>  * span have the %FW_CDEV_ISO_INTERRUPT bit set.
>=20
> Perhaps, perhaps not.  It depends on what OHCI controllers really do and
> on how we set the interrupt field if we need more than one descriptor
> for one &fw_cdev_iso_packet.

Okay:
 * This event is sent in multichannel contexts (context type
 * %FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL) for &fw_cdev_iso_packet buffer
 * chunks that have the %FW_CDEV_ISO_INTERRUPT bit set.  Whether this happe=
ns
 * when a packet is completed and/or when a buffer chunk is completed depen=
ds
 * on the hardware implementation.


Regards,
Clemens



