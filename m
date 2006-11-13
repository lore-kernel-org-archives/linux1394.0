Message-ID: <4558F32C.4060900@s5r6.in-berlin.de>
Date: Mon, 13 Nov 2006 23:35:24 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: old-style isochronous interfaces of raw1394 and ohci1394
References: <4551ECE4.2050003@s5r6.in-berlin.de>	
	<1163048592.7847.16.camel@pisces.mit.edu>	
	<200611092127.25974.dan@dennedy.org>
	<59ad55d30611131343p6373c7eco7d15f05c78d8e3b7@mail.gmail.com>
In-Reply-To: <59ad55d30611131343p6373c7eco7d15f05c78d8e3b7@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
Cc: David Moore <dcm@mit.edu>, linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

Kristian H=C3=B8gsberg wrote:
> I've seen this raw1394 sandbox patch mentioned on the list a few
> times; what does it do?

The patch enhances security towards FireWire devices by denying a
selection of request types to non-root users. With this patch,
distributors and administrators can worry a bit less about setting
/dev/raw1394 world-writable. The implementation transparently utilizes
Linux Capabilities.

Patch:
http://me.in-berlin.de/~s5r6/linux1394/work-in-progress/raw1394-security-sa=
ndbox-v1.patch
http://me.in-berlin.de/~s5r6/linux1394/work-in-progress/raw1394-security-sa=
ndbox-v2.patch

Discussion:
http://thread.gmane.org/gmane.linux.ubuntu.bugs.desktop/39391/focus=3D7736
http://thread.gmane.org/gmane.linux.kernel.firewire.devel/7859/

An earlier proposal by Jody McIntyre:
http://thread.gmane.org/gmane.linux.kernel.firewire.devel/6395/focus=3D6395

[This does of course not address security of the local host against
access from remote via FireWire. The issue here is that we need to fix
(IOW re-implement) sbp2 to work without physical DMA or/and implement
filtered physical DMA, so that ohci1394's default can be phys_dma=3D0 or
filtered.]
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D- =3D-=3D=3D -=3D=3D-=3D
http://arcgraph.de/sr/



