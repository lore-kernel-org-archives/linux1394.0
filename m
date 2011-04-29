Subject: Re: Looping Isoch Programs?
Mime-Version: 1.0 (Apple Message framework v1084)
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <4DBA6B9F.4090807@ladisch.de>
Date: Fri, 29 Apr 2011 17:38:54 -0400
Message-Id: <F8F1027F-7057-41EE-B4CB-74E4E72CC9F5@mhlabs.com>
References: <F5C695A2-9A8C-4EDD-AEEA-1AE06857C232@mhlabs.com>
	<4DBA6B9F.4090807@ladisch.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi Clemens,

Thanks for your comments!

On Apr 29, 2011, at 3:41 AM, Clemens Ladisch wrote:
> B.J. Buchalter wrote:
>> I am finding that the overhead of adding packets to the running DMA
>> program is non-trivial.=20
>>=20
>> Here is an oprofile run (note that this is with an interrupt per
>> packet):
>>=20
>> samples  %        image name               app name                 symb=
ol name
>> 2626      2.6199  vmlinux                  vmlinux                  irq_=
handler
>> 2359      2.3535  vmlinux                  test_mh                  ohci=
_queue_iso
>=20
> Does this become better if you reduce the interrupt rate from 8 kHz to
> something more sane?  ;-)

Well, the irq_handler load does go down substantially as would be expected,=
 but the=20
ohci_queue_iso call does not decrease at all. This is not surprising, becau=
se it=20
is still processing the same number of packets. And that is the point of my=
 proposal;
if the DMA program is looping, then there is no need to call ohci_queue_iso=
 at all
once the DMA program is initially established.

I'm not sure if the overhead is noticeable on a desktop class machine, but =
it is=20
definitely non-trivial on an embedded box.

As far as the interrupt rate goes, for my application, I may need to stick =
with
an interrupt per packet (for latency minimization). That may mean that I ne=
ed
to implement something in the kernel to avoid the overhead of the poll and=
=20
notifications. But based upon the measurements, currently the largest overh=
ead
is the ohci_queue_iso call.

> I'm wondering how much processing would be saved; the interrupt handler
> still needs to reset the completed descriptor, so that's one modified
> cache line either way.  What we do avoid is the syscall overhead and the
> need to write (and flush!) the wake bit of the DMA context.

Yeah -- but that cacheline is touched regardless since the descriptor status
has to be read. With a looping DMA program, we don't need to write and=20
flush the wake-bit, except for dealing with an error condition; the DMA=20
never stops executing.

> At the moment, the waking is done once for each packet, even if
> userspace tries to queue multiple packets at once; I'd estimate that
> this might be worth optimizing independently.  I'll look into it ...
>=20
>> It seems like the cleanest way to add such a thing would be to add
>> another ioctl to tell the isoch context to loop from the end to the
>> beginning. I suppose there could be a way to use one of the topmost
>> bits of the "payload length" field of the control field of
>> fw_cdev_iso_packet to set a jump or loop flag (AFAIK, the maximum
>> isoch payload is much smaller that 65535 bytes, so there should be one
>> or two bits available that could be used for that).=20
>=20
> At S3200, the maximum isoch payload is 32768 bytes.

Ok. I wonder if s3200 will actually ever be implemented on any HW at this
point. But regardless, if it is spec'ed there is no point in breaking
the support for it.

>> Off the top of my head, it looks like a workable approach might be to
>> add a flag to "struct context" to indicate that the DMA is intended to
>> loop,
>=20
> This mode changes the behaviour of the context quite a lot, so I think
> it should be a separate context type (like RECEIVE_MULTICHANNEL);
> FW_ISO_CONTEXT_TRANSMIT/RECEIVE_LOOP or something like that.

Makes sense.

>> and then to adjust the behavior of the context_tasklet and
>> handle_it_packet and handle_ir_packet_per_buffer to not retire packets,
>> but rather reset the transfer_status so of he descriptor so that it
>> can be reused.
>=20
> Agreed; possibly with entirely new handle_* functions.
>=20
>> 1) Does anyone else see the value in this?
>=20
> Yes; having a descriptor loop would be useful for most audio drivers,
> where the data is in a ring buffer.  (Although this wouldn't work if
> a playback stream's sample clock is synchronized to something else.)

It doesn't work for a scatter-gather program, but that doesn't work for=20
receive anyway. It definitely works for receive, and it can be made=20
to work with send if we add support for doing updates to the DMA program
as written. While it requires a certain approach to managing the DMA=20
buffer, if one adds support for adjusting the transmit packet sizes of the=
=20
DMA program (or including the actual valid data size in the packet),=20
you can use a looping transmit program as well.=20

Ok. I'll think more about a solution for this. I may have some questions
about how the descriptor code works, as some of it is a bit non-obvious=20
to me.

Best regards,

B.J. Buchalter
Metric Halo=20
http://www.mhlabs.com
=09





