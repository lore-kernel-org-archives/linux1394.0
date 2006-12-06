Message-ID: <4577314D.1060004@s5r6.in-berlin.de>
Date: Wed, 06 Dec 2006 22:08:29 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [ANNOUNCE] New firewire stack
References: <200612060034.kB60YnPE000349@turbo.physics.adelaide.edu.au>	<457678F8.5080503@s5r6.in-berlin.de>
	<59ad55d30612061243x6bd2d226r486e857ecbe0231e@mail.gmail.com>
In-Reply-To: <59ad55d30612061243x6bd2d226r486e857ecbe0231e@mail.gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: mhaenel@baumeroptronic.de, linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Kristian H=F8gsberg wrote:
> If pressed, I think I could do a thin video1394 compatibility driver.
> The iso api I'm providing is close to the video1394 ioctl API, and it
> should be possible to translate the ioctls to work with the in-kernel
> streaming infrastructure.  However, libdc1394 (the biggets video1394
> user) has an ieee1394 abstraction layer (since they run on Mac OS X
> too, now) so adding support for the new stack is probably better done
> as a new libdc1394 iso backend.

Are there direct users of video1394? I've got the impression that people
go through libdc1394 nowadays...
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D- =3D=3D-- --=3D-=3D
http://arcgraph.de/sr/



