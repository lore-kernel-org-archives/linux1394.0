Message-ID: <457C2724.6000207@s5r6.in-berlin.de>
Date: Sun, 10 Dec 2006 16:26:28 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [ANNOUNCE] New firewire stack
References: <BBAE756DD108364190F99D76BF1B410107821A@srv-com-1-bode.bode.local>
	<59ad55d30612061056t692284c8k4496d223048a69a8@mail.gmail.com>
	<457866BE.7000600@s5r6.in-berlin.de>
In-Reply-To: <457866BE.7000600@s5r6.in-berlin.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: =?ISO-8859-1?Q?H=E4nel_Matthias?= <mhaenel@baumeroptronic.de>, linux1394-devel@lists.sourceforge.net

I wrote:
> Kristian H=F8gsberg wrote:
>> The default userspace interface for raw IO is
>> per-node based.  It works with udev to create and remove device nodes
>> as devices are plugged and unplugged.
[...]
>  - Is there a security concept? (Distributors want one.)

PS: The capabilities based approach as proposed by Dan (Dennedy) for
raw1394 could certainly be adopted by fw-device-cdev too.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D- =3D=3D-- -=3D-=3D-
http://arcgraph.de/sr/



