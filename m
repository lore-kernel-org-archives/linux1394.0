Message-ID: <3501.10.1.4.1.1098441323.squirrel@10.1.4.1>
Subject: Wrong harddisk detection by sbp2 module Seagate 200Gb disk
From: "Roalt Zijlstra" <zijlstra@stone-it.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 22 03:53:55 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hey there,

I use firewire casing to backup stuff. I Usually used Maxtro 200Gb or 250Gb
disks which work nicely and are detected correctly using a 2.6.7 or even the
2.6.8 kernel from the Debian unstable tree.

However lately I ordered new disks and they send me Seagate Barracude 200Gb
IDE disks. the sbp2 detects the drive hotplug, but thinks the drive to be a
139Gb one.
To test if I had gone mad... I connected the cable to a regular IDE slot and
Linux detects the drive as 200Gb.

To be more specific, if I do fdisk on the IDE connected disk it tells me th=
is:
 Testkist1:/mnt# fdisk /dev/hdc

 The number of cylinders for this disk is set to 24321.
 There is nothing wrong with that, but this is larger than 1024,
 and could in certain setups cause problems with:
 1) software that runs at boot time (e.g., old versions of LILO)
 2) booting and partitioning software from other OSs
    (e.g., DOS FDISK, OS/2 FDISK)

 Command (m for help): p

 Disk /dev/hdc: 200.0 GB, 200049647616 bytes
 255 heads, 63 sectors/track, 24321 cylinders
 Units =3D cylinders of 16065 * 512 =3D 8225280 bytes

   Device Boot      Start         End      Blocks   Id  System
 /dev/hdc1               1       24321   195358401   83  Linux

 Command (m for help):

If I do this on the firewire disk it shows me this:
 Testkist1:/mnt# fdisk /dev/sdc

 The number of cylinders for this disk is set to 16709.
 There is nothing wrong with that, but this is larger than 1024,
 and could in certain setups cause problems with:
 1) software that runs at boot time (e.g., old versions of LILO)
 2) booting and partitioning software from other OSs
    (e.g., DOS FDISK, OS/2 FDISK)

 Command (m for help): p

 Disk /dev/sdc: 137.4 GB, 137438952960 bytes
 255 heads, 63 sectors/track, 16709 cylinders
 Units =3D cylinders of 16065 * 512 =3D 8225280 bytes

   Device Boot      Start         End      Blocks   Id  System
 /dev/sdc1               1       16709   134215011   83  Linux

 Command (m for help):

I think there is something with the cylinder detection wrong or whatever.
Dunno if somebody else has detected this problem. I can use the 60Gb on tho=
se
disks for the backups. In the meanwhile I wait for new Maxtor disks to arri=
ve.

I am not on the mailing list. Send replies direct.

thanks,

--=20
ing. Roalt Zijlstra         | email :  zijlstra@stone-it.com
                            | web   :  www.stone-it.com
  .~.                       |
  /V\    Stone-IT           | tel   :  +31 (0)30 22 87 995
 // \\   lINUX FOR BUSINESS | fax   :  +31 (0)30 22 87 997
/(   )\
 ^^-^^
Groenekanseweg 246, 3737 AL Groenekan, Nederland




