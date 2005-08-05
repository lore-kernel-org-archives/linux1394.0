Message-ID: <42F3161A.8030304@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: ieee1394 and gap count (was Re: sbp2 and gap count)
References: <B24387D33D980A478A2BE113479D3D4644D203@SERVER-FILE-4>
In-Reply-To: <B24387D33D980A478A2BE113479D3D4644D203@SERVER-FILE-4>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug  5 00:33:18 2005
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Matthias H=E4nel wrote:
> I began to implement a gap count optimization according IEEE1394a. When I=
=20
> am not that bussy anymore I'll try to put my user space implementation in=
to
> ieee1394.c . As you originally wrote, this will siginficantly increase th=
e=20
> speed of spb2 and any other async receive (

And async transmit too of course.

> http://marc.theaimsgroup.com/?l=3Dlinux1394-devel&m=3D109106278731947&w=
=3D2 ).

Note that e.g. filesystem performance of SBP-2 disks is not that
significantly improved as raw block read/write performance.
However, gap count optimization may also be very welcome to speed
up the reading of config ROMs by nodemgr since this usually
involves many arbitration gaps.

> The first implementation will be implemented as a table lookup and
> then I'll try to do a real arbitration gap measuring that will
> enhance everything a little bit.

Ping timeout measurement may even be a necessity with certain
hardware, e.g. PHYs with extraordinary long repeater delay.

The 1394b hardware I have here, if operating in 1394(a) mode,
requires a minimum gap count that is higher than given in the
table in IEEE 1394a. I have not yet figured out why.

BTW, there is a misinformation in my old post that you referred
to:
| The maximum value of 63 is set automatically after bus
| reconfigurations (cable connection/ disconnection, which cause
| always a rapid succession of bus resets) in order to ensure that
| asynchronous arbitration works even if the maximum allowed
| physical bus size is reached

Correction: The gap count is reset to 63 after two bus resets.
Connection or disconnection of nodes should often cause only a
single bus reset (due to connection debounce logic introduced by
IEEE 1394a). It is therefore necessary that the bus manager code
that implements gap count optimization resets the bus after
sending the PHY packet, like the spec demands. Else asynchronous
arbitration may fail after a new node joined the bus. Of course
the bus manager code has to check for consistent gap count in all
selfIDs anyway.

This additional bus reset after sending the PHY packet has to be
integrated well with the IRM and node/driver management functions
of ieee1394's nodemgr.

One more thing: contention for bus manager role has to be performed
first, at least if we want to be fully compliant to the spec (and
don't want to stay IRM but wait for bus manager contention phase to
pass). However it seems that neither OS X nor Windows actively
contend for bus manager role if their local node is not IRM. I
never saw them alter BUS_MANAGER_ID on a Linux IRM. Well, maybe
Linux failed to fulfill the lock request to BUS_MANAGER_ID but I
believe to remember that there was never such a request coming in.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-=3D =3D--- --=3D-=3D
http://arcgraph.de/sr/



