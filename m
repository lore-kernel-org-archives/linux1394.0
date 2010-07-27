Message-ID: <4C4ED7E3.5030500@s5r6.in-berlin.de>
Date: Tue, 27 Jul 2010 14:58:11 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: multichannel isochronous reception
References: <4C4C1FE5.6060107@s5r6.in-berlin.de> <4C4D4433.3000604@ladisch.de>
	<tkrat.eacf53701807c008@s5r6.in-berlin.de>
	<4C4EB5BC.5070007@ladisch.de>
In-Reply-To: <4C4EB5BC.5070007@ladisch.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Clemens Ladisch wrote:
> Stefan Richter wrote:
>> + * struct fw_cdev_event_iso_interrupt_mc - An iso buffer chunk was comp=
leted
>> ...
>> + * This event is sent in multichannel contexts (context type
>> + * %FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL) when the controller has c=
ompleted
>> + * an &fw_cdev_iso_packet buffer chunk whose %FW_CDEV_ISO_INTERRUPT bit=
 was set.
>=20
> It isn't clear what the completion of a chunk means.
>=20
> OHCI talks about packets:
> | An interrupt shall be generated ... in buffer-fill mode ... if a
> | packet completes and any of the buffers it spans have the i bits
> | set to 2=E2=80=99b11 in their corresponding descriptor blocks.

If it only was so easy. :-)

OHCI 1.0 clause 6.4.1 isoRcvIntEvent:
"An interrupt is generated on behalf of an isochronous receive context
if a =EF=AC=81nal command of a DMA descriptor block completes and its i bit=
s are
set to 2=E2=80=99b11 (interrupt always)."

OHCI 1.1 clause 6.4.1 isoRcvIntEvent:
"An interrupt shall be generated on behalf of an isochronous receive
context in buffer-fill mode or dual-buffer mode if a packet completes
and any of the buffers it spans have the i bits set to 2=E2=80=99b11 in the=
ir
corresponding descriptor blocks."

OHCI 1.0 clause 10.1 IR DMA Context Programs, table 10-1
INPUT_MORE/INPUT_LAST descriptor element summary:
[i] "Interrupt control. Valid values are 2=E2=80=99b11 to generate an Isoch=
Rx
interrupt when the descriptor is completed (see section 6.1)".

OHCI 1.1 clause 10.1.1 Buffer-Fill and Packet-per-Buffer Descriptors,
table 10-1 INPUT_MORE/INPUT_LAST descriptor element summary:
[i] "Interrupt control. Valid values are 2=E2=80=99b11 to generate an Isoch=
Rx
interrupt when the descriptor is completed (see section 6.1), or 2=E2=80=99=
b00
for no interrupt. The descriptor is completed in buffer-fill when
resCount is written zero by the Host Controller, and is completed for
packet-per-buffer when the residual count is updated."

I understand it thus:

a)  According to OHCI 1.0, it is anyone's guess when the hardware will
generate an interrupt.  When is the final command of a descriptor block
completed?  Perhaps it is when resCount in the last descriptor of a
descriptor block turns 0 (this is the final update by the controller),
but there could be different understandings of "a command completes".

b)  According to OHCI 1.1, the hardware generates an interrupt if i=3D3
and either the latest packet fills up the buffer entirely, or --- more
likely --- the latest packet starts in this buffer and spills over into
the next.  In the latter case, we cannot safely read the latest packet
yet, but we can read all packets that came before it.  ---  We receive
more or other interrupts than this one if the hardware implementer
ignored the new sentence in table 10-1 and interpreted the term "spans"
in the new sentence in clause 6.4.1 in such a way that we hopefully get
any interrupt at all. :-)

[At least the descriptions of IR bufferFill and AR bufferFill are
consistent.  But in AR, we don't listen to buffer interrupts but to
packet interrupts.  IR only offers buffer interrupts.]

> So:
>  * struct fw_cdev_event_iso_interrupt_mc - iso packet(s) completed
>  ...
>  * This event is sent in multichannel contexts (context type
>  * %FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL) when the controller has com=
pleted
>  * one or more packets and any of the &fw_cdev_iso_packet buffer chunks t=
hey
>  * span have the %FW_CDEV_ISO_INTERRUPT bit set.

Perhaps, perhaps not.  It depends on what OHCI controllers really do and
on how we set the interrupt field if we need more than one descriptor
for one &fw_cdev_iso_packet.

>> + * @tail:	Tail offset relative to the start of the mmap()'ed buffer
>>
>> Or call it differently?
>=20
> "Tail" means the end of a list, but we are not at the end of the list of
> submitted buffer chunks.
>=20
> This is the position in the buffer between the part that contains valid
> packet data and the part that is not yet used (or was not yet used at
> the time the event was generated).  I'd call it "completed".

OK.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- -=3D=3D=3D =3D=3D-=3D=3D
http://arcgraph.de/sr/



