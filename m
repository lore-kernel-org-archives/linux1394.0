From: Michel Scherhage <techlab@dhd4all.com>
Message-ID: <200419175249.960366@pcms>
In-Reply-To: <200419174544.175513@pcms>
Subject: Re: Firewire webcam to v4l output
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan  9 08:55:01 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

>=A0I just realized this response made the assumption that you know about
>=A0and have tried the dc1394_vloopback utility already in libdc1394. When I
>=A0say "my CVS version" I am referring to the libdc1394 CVS.
>
>=A0Also regarding directness... It is extremely direct as it supports mmap
>=A0DMA from the camera via video1394, and it supports mmap through
>=A0vloopback. Sure, you could possibly get away with one less memory copy
>=A0and less context switches as a direct kernel module, but it is
>=A0nonetheless very efficient as it is. The one place where it does a copy
>=A0allows me to reformat the memory or resample the image to greater
>=A0accomodate the V4L consuming application's request. And these are things
>=A0that are not supposed to be done in the kernel space, thus making
>=A0vloopback such a wonderful thing.

Thanks for your reply,

I would be satisfied with the vloopback solution if I could get it to work.
I'm using the vloopback 0.9.1 version with some manually added patches.

It compiles correctly now and seems to work. However when I use the
camsource v4l grabber it gives me a 'Segmentation fault' when I try to
access the v4l device output.

Camsource website:
http://camsource.sourceforge.net/

The camsource utility works with my usb webcam. So the problem must
be somewhere in the vloopback module or dc1394_vloopback utility.

I'm using the dc1394_vloopback which I downloaded from the sourceforge
website and not any CVS updates. Are these source files more bug free?

Maybe you can send me your working copy of the vloopback module.

Cheers,
Michel Scherhage






