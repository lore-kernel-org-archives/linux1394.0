Message-ID: <533df3cf050812062137869694@mail.gmail.com>
From: Michal Porzuczek <mporzuczek@gmail.com>
Subject: Re: Some Questions about Libraw1394 Please Help
In-Reply-To: <42FC6928.4020907@s5r6.in-berlin.de>
Mime-Version: 1.0
References: <533df3cf050809064860636df9@mail.gmail.com>
	 <42FB8FD6.4000004@s5r6.in-berlin.de>
	 <533df3cf05081112521e9006ad@mail.gmail.com>
	 <200508112248.57281.matthias@php-site.de>
	 <42FC60A3.6040906@informatik.uni-bremen.de>
	 <42FC6928.4020907@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 12 06:29:35 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Arne Caspari <arnem@informatik.uni-bremen.de>

On 8/12/05, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> Arne Caspari wrote:
> > He has a camera that captures >1000 FPS high resolution images ( 512x512
> > or even 1024x1024 ) to internal memory. The images have to be fetched
> > asynchronously.

The commands sent to/from the camera are sent asynchronously but the
images that are fetched from the camera isosynchronously.

> Does the PC fetch them by read requests (and Michal has to implement a
> tag handler that catches read responses from the camera)? Or does the
> camera write to the PC's memory, similar to how SBP-2 works (and Michal
> hast to implement an ARM tag handler that catches write requests to the
> PC)? Well, I guess Michal might get answers to such questions from the
> camera's manufacturer.
> --

The images are of less importance right now, all I want to do right
now is actually communicate with the camera, try to actually send a
command to the camera and get a response from it. I attached the
command list pdf, and a telegram header file for the Windows SDK,
hopefully this will clear some things up. What I'm trying to do so far
is just to get the camera information. The weird thing is:

for the following code:
quadlet_t test =3D 0x100110;
raw1394_write(handle, raw1394_get_local_id(handle), 0xF8000000L, 4, &test);

dmesg shows me the following:
ieee1394: send packet local: ffc0bd00 ffc00000 f8000000 00100110
ieee1394: received packet: ffc0bd00 ffc00000 f8000000 00100110
ieee1394: send packet local: ffc0bd20 ffc07000 00000000
ieee1394: received packet: ffc0bd20 ffc07000 00000000

now I'm not sure why the address has been cut off for one and secondly
why does it send the secondary packet when it dosen't specify to?

Thanks for the help everyone.

Michal



