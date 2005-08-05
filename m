Message-ID: <42F3BB53.50507@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: ieee1394 and gap count
References: <B24387D33D980A478A2BE113479D3D4644D206@SERVER-FILE-4>
In-Reply-To: <B24387D33D980A478A2BE113479D3D4644D206@SERVER-FILE-4>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug  5 12:19:22 2005
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Matthias H=E4nel wrote:
> Hello Stefan,
>=20
>=20
>>The 1394b hardware I have here, if operating in 1394(a) mode,
>>requires a minimum gap count that is higher than given in the
>>table in IEEE 1394a. I have not yet figured out why.
>=20
> That's pretty weird. I couldn't find a difference between a and b=20
> nodes at this time. If you have more information please let me=20
> know.

These PHYs either have a very long repeater delay in "a" mode
or there is simply a hardware bug. The one 1394b host adapter
card I have her does not work too well.
http://marc.theaimsgroup.com/?m=3D111495906102563
http://www.linux1394.org/view_device.php?id=3D918
http://www.linux1394.org/view_device.php?id=3D917
http://www.linux1394.org/view_device.php?id=3D916
http://www-s.ti.com/sc/psheets/sllz015a/sllz015a.pdf

>>This additional bus reset after sending the PHY packet has to be
>>integrated well with the IRM and node/driver management functions
>>of ieee1394's nodemgr.
>=20
> Yes, that will be the hardest thing to do.
>=20
>>One more thing: contention for bus manager role has to be performed
>>first,

By "first" I meant "before modifying the gap count".

>>at least if we want to be fully compliant to the spec (and
>>don't want to stay IRM but wait for bus manager contention phase to
>>pass). However it seems that neither OS X nor Windows actively
>>contend for bus manager role if their local node is not IRM.
[...]
> The order should be IRM and then gap count optimization but besides=20
> this it should be totally independent I think.

Hmm, I think we were talking about different things. Gap
count optimization should be optional, and one should be able
to switch it off but leave IRM on. On the other, gap count
optimization as well as all IRM functions which are currently
implemented in nodemgr have something in common: They are bus
management functions which can be performed by a bus manager
or, if there is no bus manager present, by the IRM.

BTW, ieee1394 always has got a variable for the bus manager ID
and nodemgr even looks at this variable, however the variable
is never populated with the actual bus manager ID. The bus
manager ID has to be read from IRM's CSR, but not before 625ms
after a bus reset.

If we don't implement bus manager capability (including bus
manager contention), we still could implement gap count
optimization, then in the role of the IRM. The big drawback is
that the IRM must wait at least for these 625ms after bus reset
before it is allowed to manage the bus in place of a real bus
manager.

I currently believe that the sooner the PHY packet and bus reset
for gap count optimization follow after a bus reset, the better.
This opportunity for a bus reset should be used for an IRM
related bus reset too. I.e. nodemgr's current IRM routines had to
be performed earlier than by our current code. Such changes need
of course much field testing.

One thing is for sure: Gap count optimization has to be completed
either _before_ nodemgr read all config ROMs and all high-level
driver probes and updates were performed, or it has to be done
_after_ that --- but not in between.

I hope such a change in reset timing also fixes the problem where
"The root node is not cycle master capable; selecting a new root
node and resetting..." is consistently followed by "error parsing
config ROM" or by a silent failure to detect an external device's
type. But ideally we find a fix for this problem before we add
further complexity with bus manager code.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-=3D =3D--- --=3D-=3D
http://arcgraph.de/sr/



