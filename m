Message-Id: <200402152144.i1FLiFkZ016258@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Persistent devices using nodemgr with driver support
In-Reply-To: <402FDBEA.5040907@bitplanet.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 15 13:48:06 2004
Content-Type: TEXT/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 15 Feb, Kristian H=F8gsberg wrote:
> If you unplug a mounted drive in the first place, you're in trouble=20
> already.  With this limbo-idea, you can plug it back in and have it work=
=20
> again.

If I understood Ben correctly, there are more motives behind the
idea than obvious user comfort. Avoid race conditions during
hotplug situations; avoid unecessary SCSI bus scans; help with
bus migration of nodes...
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-- --=3D- -=3D=3D=3D=3D
http://arcgraph.de/sr/




