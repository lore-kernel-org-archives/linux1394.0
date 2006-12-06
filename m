Message-ID: <45773DCA.9050300@ai.sri.com>
Date: Wed, 06 Dec 2006 14:01:46 -0800
From: Kurt Konolige <konolige@AI.SRI.COM>
MIME-Version: 1.0
Subject: Re: [ANNOUNCE] New firewire stack
References: <200612060034.kB60YnPE000349@turbo.physics.adelaide.edu.au>	<457678F8.5080503@s5r6.in-berlin.de>	<59ad55d30612061243x6bd2d226r486e857ecbe0231e@mail.gmail.com>
	<4577314D.1060004@s5r6.in-berlin.de>
In-Reply-To: <4577314D.1060004@s5r6.in-berlin.de>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, mhaenel@baumeroptronic.de, linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Yes, we use video1394 for access to FW cameras.  Anything that's=20
non-DCAM compliant would go directly through video1394.

Cheers --Kurt

Stefan Richter wrote:
> Kristian H=F8gsberg wrote:
>> If pressed, I think I could do a thin video1394 compatibility driver.
>> The iso api I'm providing is close to the video1394 ioctl API, and it
>> should be possible to translate the ioctls to work with the in-kernel
>> streaming infrastructure.  However, libdc1394 (the biggets video1394
>> user) has an ieee1394 abstraction layer (since they run on Mac OS X
>> too, now) so adding support for the new stack is probably better done
>> as a new libdc1394 iso backend.
>=20
> Are there direct users of video1394? I've got the impression that people
> go through libdc1394 nowadays...



