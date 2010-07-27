Message-ID: <4C4EB5BC.5070007@ladisch.de>
Date: Tue, 27 Jul 2010 12:32:28 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: multichannel isochronous reception
References: <4C4C1FE5.6060107@s5r6.in-berlin.de> <4C4D4433.3000604@ladisch.de>
	<tkrat.eacf53701807c008@s5r6.in-berlin.de>
In-Reply-To: <tkrat.eacf53701807c008@s5r6.in-berlin.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Stefan Richter wrote:
> + * struct fw_cdev_event_iso_interrupt_mc - An iso buffer chunk was compl=
eted
> ...
> + * This event is sent in multichannel contexts (context type
> + * %FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL) when the controller has co=
mpleted
> + * an &fw_cdev_iso_packet buffer chunk whose %FW_CDEV_ISO_INTERRUPT bit =
was set.

It isn't clear what the completion of a chunk means.

OHCI talks about packets:
| An interrupt shall be generated ... in buffer-fill mode ... if a
| packet completes and any of the buffers it spans have the i bits
| set to 2=E2=80=99b11 in their corresponding descriptor blocks.

So:
 * struct fw_cdev_event_iso_interrupt_mc - iso packet(s) completed
 ...
 * This event is sent in multichannel contexts (context type
 * %FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL) when the controller has compl=
eted
 * one or more packets and any of the &fw_cdev_iso_packet buffer chunks they
 * span have the %FW_CDEV_ISO_INTERRUPT bit set.

> + * @tail:	Tail offset relative to the start of the mmap()'ed buffer
>=20
> Or call it differently?

"Tail" means the end of a list, but we are not at the end of the list of
submitted buffer chunks.

This is the position in the buffer between the part that contains valid
packet data and the part that is not yet used (or was not yet used at
the time the event was generated).  I'd call it "completed".


Regards,
Clemens



