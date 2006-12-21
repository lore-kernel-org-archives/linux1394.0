Message-ID: <458AB642.9060400@s5r6.in-berlin.de>
Date: Thu, 21 Dec 2006 17:28:50 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: keeping the cycle master in check (was Re: [PATCH 2/4] Add device
	probing and sysfs integration.)
References: <20061220005831.GD11746@devserv.devel.redhat.com>	
	<4589B9DE.5070406@s5r6.in-berlin.de>
	<59ad55d30612201513yc1191adg8fe0b163019c2109@mail.gmail.com>
In-Reply-To: <59ad55d30612201513yc1191adg8fe0b163019c2109@mail.gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net

Kristian H=F8gsberg wrote:
[as IRM, set the root node's STATE_SET.cmstr?]
> Yeah... it's not really clear that it makes a difference, and the
> 'suppose' in the comment hints that I'm not really sure I want to
> implement it.  Probably not...

It seems as if it is not required. OTOH it shouldn't do harm if we did.
Buggy firmwares or buggy silicon excepted...

Curious. Shouldn't ohci1394 / fw-ohci check for cycleLost interrupt
events and tell dmesg about it?

BTW, patch "ieee1394/ohci1394: CycleTooLong interrupt management" by
Jean-Baptiste Mur, commit 57fdb58fa5a140bdd52cf4c4ffc30df73676f0a5,
looks worth duplicating in fw-ohci. This fixed loss of cycle master
functionality for the author which occurred in random intervals without
detectable reason. http://marc.theaimsgroup.com/?t=3D114227472500005
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D- =3D=3D-- =3D-=3D-=3D
http://arcgraph.de/sr/



