Message-ID: <4274ECC1.2030609@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: 1394b async arbitration problems (was: miscellaneous observations)
References: <4274382D.2010208@s5r6.in-berlin.de>
In-Reply-To: <4274382D.2010208@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May  1 07:50:55 2005
Content-Type: text/plain; charset="windows-1252"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> - An INIC-2430 based 2.5" enclosure, when subjected to "hdparm -tT" at=20
> the 1394b card, only provokes two aborted read(10) commands, nothing=20
> else. It works on my 1394a card though.
> - An OXUF922 based 3.5" enclosure yields 17 MB/s at the 1394b card but=20
> 34 MB/s at the 1394a card (with hdparm, after lowering the gap count).=20
> The 1394b card is just a 32bit PCI card and will probably not operate as=
=20
> fast as S800 would allow, however it should still be faster than the=20
> 1394a card.

2.5" disk: AVLAB 1394b-to-IDE 2.5=94 Drive Kit, 80 GB 4200 R/min disk.
3.5" disk: MacPower IceCube 800, OXUF922 link, 400 GB 7200 R/min disk.
Host adapter: AVLAB 1394b 3-Port PCI-32 bit, TSB82AA2 link.

All three devices feature a TSB81BA3 phy. They appear to be revision A
chips. TI has an interesting errata document about them.

So I made some more tests:


*a* 1394b Beta bus
------------------
1.) host--3.5": 17 MB/s (measured by hdparm)

*b* mixed 1394b/ 1394a bus, 3 nodes
-----------------------------------
2.) host--3.5"--1394a hub, gap count =3D 63: 33 MB/s
3.) same as 2., gap count =3D 5 (for 1 hop): 29 MB/s
4.) same as 2., gap count =3D 7 (for 2 hops): 38 MB/s
5.) same as 2., gap count =3D 12: 53 MB/s
Gap counts higher than 12 give lower throughput. The same 400 GB=20
harddisk delivers about 60 MB/s if attached to an internal IDE channel,=20
according to hdparm.

*c* mixed 1394b/ 1394a bus, 4 nodes
-----------------------------------
6.) 2.5"--host--3.5"--1394 hub, gap count =3D 63: 26 MB/s (2.5")
7.) same as 7., gap count =3D 12: 26 MB/s (2.5")
The 3.5" disk is as fast as in tests 2 and 5, respectively.
The 2.5" disk is unresponsive if gap count is 11 or lower; hdparm fails
after an ``aborting sbp2 command=B4=B4. It was not the typical random
failure like it is often reported for Linux 2.6 but rather a prompt and
repeatable failure.

*d* 1394b Beta bus
------------------
8.) host--2.5": hdparm fails after two or three ``aborting sbp2 command=B4=
=B4.

*e* mixed 1394b/ 1394a bus, 3 nodes
-----------------------------------
9.) host--3.5"--1394a hub, gap count =3D 63...12: 26 MB/s
Again, hdparm fails after one ``aborting sbp2 command=B4=B4 if gap count was
set lower than 12.


In other words, 1394b Beta mode does not work with these phys, or with
this combination of phys and links. In addition, 1394a arbitration does
not work as expected. Maybe the repeater delays are longer than those of=20
most 1394a phys, at least if 1394b Beta hops and 1394a hops are attached
at the same time.

I don't think Linux is responsible for either of these problems.
However, TI's errata do not cover these two problems, only some issues
of similar nature.

BTW, gscanbus shows the topology of tests 6 and 7 as
2.5"--3.5"--host--hub. It gets the topology right in the other tests.
Luckily, the demigod of hotplugging remained placid during most of the=20
session. Did you know his idol looks half rabbit, half bonobo?
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-=3D -=3D-=3D ----=3D
http://arcgraph.de/sr/



