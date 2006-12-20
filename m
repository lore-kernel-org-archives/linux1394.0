Message-ID: <45897478.6070308@redhat.com>
Date: Wed, 20 Dec 2006 12:35:52 -0500
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH 0/4] New firewire stack - updated patches
References: <20061220005822.GB11746@devserv.devel.redhat.com>
	<458913AC.7080300@s5r6.in-berlin.de>
In-Reply-To: <458913AC.7080300@s5r6.in-berlin.de>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Stefan Richter wrote:
> Kristian H=F8gsberg wrote:
> ...
>> to sum up the changes:
>>
>>  - Got rid of bitfields.
>>
>>  - Tested on ppc, ppc64 x86-64 and x86.
>>
>>  - ioctl interface tested on 32-bit userspace / 64-bit kernels.
>>
>>  - ASCIIfied sources.
>>
>>  - Incorporated Jeff Garziks comments.
>>
>>  - Updated to work with the new workqueue API changes.
>>
>>  - Moved subsystem to drivers/firewire from drivers/fw.
>>
>> plus a number of bug fixes.
>=20
> Congrats. WRT the 1st, 3rd, and 5th item you are now ahead of mainline's
> stack. :-)

Hehe, yeah, I saw the big FIXME in raw1394.c about compat_ioctl.  But=20
raw1394.c shouldn't be that hard to fix, the ioctl structs are using=20
explicitly sized types and u64 for userspace pointers, the one problem I se=
e=20
is that some of the 64-bit fields aren't 64-bit aligend.

>> As mentioned last time, the stack still lacks isochronous receive
>> functionality to be on par with the old stack, feature-wise.  This is
>> the one remaining piece of feature work kernel-side.  When that is
>> done, I have a couple of TODO items in user space:
>=20
> Actually there are also eth1394 and pcilynx to be pulled over. Eth1394
> should be quite easy to do for anybody after iso reception is settled in
> your stack. Pcilynx could follow depending on developer interest. It's
> increasingly rare hardware and the few old machines which have it can be
> cheaply upgraded to OHCI (which performs better for SBP-2 anyway).

Well... I don't think eth1394 was ever used much and it's not something I p=
lan=20
to port over.  The only thing I've ever heard people say about it is that i=
t's=20
annoying because it screws up their network interface ordering.  And Window=
s=20
Vista will drop the IP over 1394 functionality, which is another data point=
=20
about how widely used this standard is.

I'm not planning to port the pcilynx driver either.  I think it's a sore po=
int=20
for the old stack as it is - nobody uses it or tests it and it's continousl=
y=20
bit-rotting.  So I'd rather not support it.  However, it can perform as wel=
l=20
as an OHCI card for SBP-2.  If you set up a self-modifying DMA program it c=
an=20
read and write system memory without CPU intervention too.

>>  - Make a libraw1394 compatibility library
>=20
> Consider using libraw1394 right from the start of this porting project.
> If there is only one libraw1394 (which works with raw1394 and with
> fw-device-cdev), enthusiasts might have an easier time to test your stack.

Hmm, maybe.  There is going to be completely different code paths for each =
API=20
entry point and not a lot of code sharing.  But there is definitely some me=
rit=20
to only having one library, and if it could detect the kernel interface=20
automatically and just work that would be even better.

cheers,
Kristian





