Message-ID: <4B6D6E89.30802@s5r6.in-berlin.de>
Date: Sat, 06 Feb 2010 14:28:41 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 15203] Disconnects on heavy load
References: <bug-15203-4803@http.bugzilla.kernel.org/>
	<201002031716.o13HGVRb018121@demeter.kernel.org>
In-Reply-To: <201002031716.o13HGVRb018121@demeter.kernel.org>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Forwarded for the list.

bugzilla-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=3D15203
>=20
> --- Comment #3 from J=F6rg Sommer <joerg@alea.gnuu.de>  2010-02-03 17:16:30=
 ---
> The firewire-sbp2 suffers from the same problem.
>=20
> Feb  3 17:44:46 ibook kernel: [18048.266475] firewire_ohci: Added fw-ohci=
 device 0002:20:0e.0, OHCI version 1.10
> Feb  3 17:44:47 ibook kernel: [18048.766781] firewire_core: created devic=
e fw0: GUID 000a95fffeb23f48, S400
> Feb  3 17:44:47 ibook kernel: [18048.779537] scsi6 : SBP-2 IEEE-1394
> Feb  3 17:44:47 ibook kernel: [18048.779778] firewire_core: created devic=
e fw1: GUID 0010b9021147235d, S400
> Feb  3 17:44:47 ibook kernel: [18048.779793] firewire_core: phy config: c=
ard 0, new root=3Dffc1, gap_count=3D5
> Feb  3 17:44:47 ibook kernel: [18048.979935] firewire_sbp2: fw1.0: logged=
 in to LUN 0000 (0 retries)
> Feb  3 17:44:48 ibook kernel: [18048.983272] scsi 6:0:0:0: Direct-Access =
    Maxtor   OneTouch         0121 PQ: 0 ANSI: 4
> Feb  3 17:44:48 ibook kernel: [18048.985219] sd 6:0:0:0: [sdb] 976773168 =
512-byte logical blocks: (500 GB/465 GiB)
> Feb  3 17:44:48 ibook kernel: [18048.985972] sd 6:0:0:0: [sdb] Write Prot=
ect is off
> Feb  3 17:44:48 ibook kernel: [18048.985983] sd 6:0:0:0: [sdb] Mode Sense=
: 2d 08 00 00
> Feb  3 17:44:48 ibook kernel: [18048.987002] sd 6:0:0:0: [sdb] Got wrong =
page
> Feb  3 17:44:48 ibook kernel: [18048.987011] sd 6:0:0:0: [sdb] Assuming d=
rive cache: write through
> Feb  3 17:44:48 ibook kernel: [18048.989597] sd 6:0:0:0: [sdb] Got wrong =
page
> Feb  3 17:44:48 ibook kernel: [18048.989608] sd 6:0:0:0: [sdb] Assuming d=
rive cache: write through
> Feb  3 17:44:48 ibook kernel: [18048.989619]  sdb: unknown partition table
> Feb  3 17:44:48 ibook kernel: [18049.020862] sd 6:0:0:0: [sdb] Got wrong =
page
> Feb  3 17:44:48 ibook kernel: [18049.020876] sd 6:0:0:0: [sdb] Assuming d=
rive cache: write through
> Feb  3 17:44:48 ibook kernel: [18049.020886] sd 6:0:0:0: [sdb] Attached S=
CSI disk
> Feb  3 17:45:17 ibook kernel: [18078.601471] kjournald starting.  Commit =
interval 5 seconds
> Feb  3 17:45:17 ibook kernel: [18078.607698] EXT3-fs (sdb): using interna=
l journal
> Feb  3 17:45:17 ibook kernel: [18078.607729] EXT3-fs (sdb): mounted files=
ystem with writeback data mode
> Feb  3 18:00:54 ibook kernel: [19015.905198] firewire_core: phy config: c=
ard 0, new root=3Dffc1, gap_count=3D5
> Feb  3 18:00:59 ibook kernel: [19021.283668] firewire_core: phy config: c=
ard 0, new root=3Dffc1, gap_count=3D5
> Feb  3 18:01:00 ibook kernel: [19022.406139] firewire_sbp2: fw1.0: orb re=
ply timed out, rcode=3D0x00
> Feb  3 18:01:00 ibook kernel: [19022.406152] firewire_sbp2: fw1.0: failed=
 to reconnect
> Feb  3 18:01:01 ibook kernel: [19022.605714] firewire_sbp2: fw1.0: error =
status: 0:10
> Feb  3 18:01:01 ibook kernel: [19022.606118] firewire_sbp2: fw1.0: logged=
 in to LUN 0000 (0 retries)
> Feb  3 18:01:01 ibook kernel: [19022.840913] sd 6:0:0:0: [sdb] Unhandled =
error code
> Feb  3 18:01:01 ibook kernel: [19022.840929] sd 6:0:0:0: [sdb] Result: ho=
stbyte=3D0x02 driverbyte=3D0x00
> Feb  3 18:01:01 ibook kernel: [19022.840938] sd 6:0:0:0: [sdb] CDB: cdb[0=
]=3D0x2a: 2a 00 31 2a 97 34 00 00 08 00
> Feb  3 18:01:01 ibook kernel: [19022.840956] end_request: I/O error, dev =
sdb, sector 824874804
> Feb  3 18:01:01 ibook kernel: [19022.840967] Buffer I/O error on device s=
db, logical block 206218701
>=20
> Therefore, I guess the device is broken. Do you think it's possible to ad=
d an
> workaround that prevents this?

--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- --=3D- --=3D=3D-
http://arcgraph.de/sr/



