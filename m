From: Peter Antoniac <theSeinfeld@users.sourceforge.net>
Subject: allocation failed: out of vmalloc space error treating and
	VIDEO1394_IOC_LISTEN_CHANNEL =?iso-8859-1?q?ioctl=A0failed?= problem
Date: Wed, 10 Jan 2007 00:23:39 +0900
References: <mailman.59.1168027378.1221.libdc1394-devel@lists.sourceforge.net>
In-Reply-To: <mailman.59.1168027378.1221.libdc1394-devel@lists.sourceforge.net>
MIME-Version: 1.0
Message-Id: <200701100023.39964.theSeinfeld@users.sourceforge.net>
Reply-To: theSeinfeld@users.sourceforge.net
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: libdc1394-devel@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

Hi all,

I've been trying to get a resolution to the problem with vmalloc error (the=
=20
<<allocation failed: out of vmalloc space - use vmalloc=3D<size> to increas=
e=20
size.>> kernel error message thing). The plan how to resolve the issue is=20
simple; get the buffer size that we try to allocate (vmmap.nb_buffers *=20
vmmap.buf_size) and compare it to the VMALLOC_RESERVED. If too big, error=20
with explanation how to fix it. If small, other error (usual out of mem).=20
Problem is: how to get the VMALLOC_RESERVED value for the kernel that is=20
running? I couldn't find any standard way to do that (something to apply to=
=20
GNU Linux and the like). All the things I could get were the default value=
=20
being 128MiB :) and that is it. Now, I could just put 128, but what if=20
somebody changes that, or in some new distro suddenly decides to make it=20
different? Even worse, what if it is an old kernel with 64 setting?

Currently, in the SVN version, Damien was kind to change so that a message=
=20
gets printed with a full explanation of how to treat it. Still, this is a=20
compromise solution and not the elegant one that I was looking for. I belie=
ve=20
and hope that maybe somebody had this issue before and could help with some=
=20
suggestions...

So, my question is: anybody knows the way to get to the kernel value like=20
VMALLOC_RESERVED or something around this area (a function like getpagesize=
=20
or sysconf)? It will do a great deal to solve the problematic error treatme=
nt=20
in the library...

Thank you.

For your reference, this is in response to this line of thinking or the=20
libdc1394-devel thread:
[...]
> > When I set NUM_BUFFERS (number of DMA buffers) to a value greater than 5
> > the program dies like this:
> >
> > (dc1394_capture.c) VIDEO1394_IOC_LISTEN_CHANNEL ioctl failed!
> > Libdc1394 error (dc1394_capture.c:dc1394_capture_setup_dma:382): Capture
> > is not set : Could not setup DMA capture
[...]
> > [17723533.496000] video1394_0: Iso receive DMA: 8 buffers of size
> > 6627328 allocated for a frame size 6624000, each with 1619 prgs
> > [17723533.516000] video1394_0: iso context 0 listen on channel 1
> > [17723533.712000] ieee1394: Node [1-01:1023] wants to release broadcast
> > channel 31. =A0Ignoring.
> > [17723534.448000] video1394_1: mask: 0000000000000004 usage:
> > 0000000000000000
> > [17723534.448000]
> > [17723534.508000] video1394_1: Iso receive DMA: 8 buffers of size
> > 6627328 allocated for a frame size 6624000, each with 1619 prgs
> > [17723534.532000] video1394_1: iso context 0 listen on channel 2
> > [17723534.728000] ieee1394: Node [2-01:1023] wants to release broadcast
> > channel 31. =A0Ignoring.
> > [17723535.464000] video1394_2: mask: 0000000000000008 usage:
> > 0000000000000000
> > [17723535.464000]
> > [17723535.464000] printk: 11 messages suppressed.
> > [17723535.464000] allocation failed: out of vmalloc space - use
> > vmalloc=3D<size> to increase size.
> > [17723535.464000] dma_region_alloc: vmalloc_32() failed
> > [17723535.464000] video1394_2: Failed to allocate dma buffer
> > [17723535.464000] video1394_2: Couldn't allocate ir context
> > [17723535.668000] video1394_0: On release: Iso receive context 0 stop
> > listening on channel 1
> > [17723535.676000] video1394_1: On release: Iso receive context 0 stop
> > listening on channel 2
[...]
> ------------------------------
>
> Message: 2
> Date: Fri, 05 Jan 2007 17:30:39 +0100
> From: Martin Peris <xxxxxxxxxxxxxxxxxxx>
> Subject: Re: [libdc1394-devel] [SPAM RBL] Re:
> =A0=A0=A0=A0=A0=A0=A0=A0VIDEO1394_IOC_LISTEN_CHANNEL=A0=A0=A0=A0ioctl fai=
led! and Bad images
> To: Damien Douxchamps <xxxxxxxxxxxxxxxxxxxxx>
> Cc: libdc1394-devel <xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx>
[...]
> I think I have some answers...
>
> I've been investigating a bit, and the =A0problem with the limit in the
> size of the allocated DMA buffer =A0is not so obscure.
>
> vmalloc_32() allocate virtually contiguous memory (32bit addressable),
> the default maximum amount of memory reserved for this depends on each
> kernel compilation, and in my case it was set to 128Mbytes that's why I
> had an error if tried to allocate too many buffers.
>
> =A0but at boot time you can specify how much virtually contiguous memory
> you want with the parameter vmalloc, so if you want about 512Mbytes of
> memory for vmalloc you should add the parameter vmalloc=3D536870912 to the
> line that defines the kernel parameters. (If you use grub there should
> be a line like this on /boot/grub/menu.lst)
>
> kernel =A0 =A0 =A0 =A0 =A0/boot/vmlinuz-2.6.15-27-686 root=3D/dev/sda2
> vmalloc=3D536870912 ro quiet splash
>
>
> That killed my problem with:
>
> dc1394_capture.c) VIDEO1394_IOC_LISTEN_CHANNEL ioctl failed!
> Libdc1394 error (dc1394_capture.c:dc1394_capture_setup_dma:382): Capture
> is not set : Could not setup DMA capture
[...]



