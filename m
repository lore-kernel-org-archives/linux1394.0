Message-ID: <3F7C7E72.20108@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Deprecating speed map
References: <3F7B4887.4000805@bitplanet.net> <1065048920.6656.588.camel@stevek.sncorp.intranet.com>
In-Reply-To: <1065048920.6656.588.camel@stevek.sncorp.intranet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct  2 12:38:04 2003
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Steve Kinneberg wrote:
> On Wed, 2003-10-01 at 14:35, Kristian H=C3=B8gsberg wrote:
>=20
> > Hi,
> >
> > Another thing I'ld like to discuss, in relation to the incremental bus=
=20
> > scan algorithm, is deprecating the speed map.

[...]

> > Thoughts?
>=20
> Sounds good to me.  A quick grep of the kernel code shows that eth1394
> and sbp2 are the only users of it and a dummy value could be used in the
> eth1394 case anyway since it only looks up the speed of data packets
> destined for itself.  If there are no user space users of SPEED_MAP then
> simply chucking it out the window and not handling requests to that
> address range would be compliant with 1394a-2000.

I just checked those two places and sbp2.c only uses it to determine the=20
max speed from the local node to the sbp2 device - this functionality=20
will be provided by the new topology code.  And as you say, eth1394 only=20
looks up the speed of the local node.

The only use for the speed map in user space would be streaming=20
applications. You can't specify the transmit speed for asynchronous=20
traffic. The raw iso transmit api takes a speed parameter, which=20
specifies the speed the iso packets should be sent with.  Of course user=20
  space can calculate the max speed from the self ID packets, but if=20
there are streaming applications that use the speed map instead, maybe a=20
raw1394 function should be added to query the max speed to a remote node.

For now, I'll just discard the speed map entirely, when we fold the=20
branch back into main, we'll see if somebody misses the speed map.

Kristian




