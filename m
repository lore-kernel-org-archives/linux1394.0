Message-ID: <457866BE.7000600@s5r6.in-berlin.de>
Date: Thu, 07 Dec 2006 20:08:46 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [ANNOUNCE] New firewire stack
References: <BBAE756DD108364190F99D76BF1B410107821A@srv-com-1-bode.bode.local>
	<59ad55d30612061056t692284c8k4496d223048a69a8@mail.gmail.com>
In-Reply-To: <59ad55d30612061056t692284c8k4496d223048a69a8@mail.gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: =?ISO-8859-1?Q?H=E4nel_Matthias?= <mhaenel@baumeroptronic.de>, linux1394-devel@lists.sourceforge.net

Kristian H=F8gsberg wrote:
> The default userspace interface for raw IO is
> per-node based.  It works with udev to create and remove device nodes
> as devices are plugged and unplugged.
[...]

Depending on the application/ protocol, software talks to
1.) a bus,
2.) a channel on a bus,
3.) a node, identified by its node node ID (=3D phy ID + bus ID),
3'.) the BM or IRM, identified by the BM_ID or IRM_ID of a bus,
4.) a node, identified by its EUI-64 (independent of a bus),
5.) a unit on a node,
6.) or installs ROM entries and address range mappings on the local node.

Except as far as provided by libraries, there is currently no
abstraction for 3', 4, and 5, therefore software has to resolve them to 3.

If I understood you correctly, you intend to
 - create device files per 4,
 - talk to 5 and 4 per 4,
 - talk to 3 and 1 per the device file of a local node.

Questions:
 - How to talk and listen to 2?
 - How to talk to 3'?
 - Why not use one device file for all?
 - Is there a security concept? (Distributors want one.)
 - Isn't it strange to talk to some_node (by node ID) through
   the device file of the local_node?

Or back to my second sentence: Is it a good choice to provide the
abstraction for 4 (and maybe even 3') in the kernel? Some points speak
for it, e.g. the necessity to fetch and update config ROMs in the kernel
for in-kernel drivers while the same requirement exists in userspace.
But as I pointed out, even userspace has to have access to other levels
of abstraction too (higher, lower, or just different ones). Your
solution (make the local node's device file a special one, as it
provides extra access methods on a lower abstraction level than the
other device files do) seems somewhat forced. Maybe all the different
kinds of access should be possible through all of the files, except 6
which is only effective on the local node anyway. But then, what is the
advantage of multiple device files versus one global file?
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D- =3D=3D-- --=3D=3D=3D
http://arcgraph.de/sr/



