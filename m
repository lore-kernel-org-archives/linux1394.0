Message-ID: <1ecc9bec5130f18140faf87a3fe3c1a7.squirrel@www.dirwiz.net>
In-Reply-To: <20130608120507.7139c724@stein>
References: <b85febb6eaee1170405ee6d7a9ec5c7a.squirrel@www.dirwiz.net>
	<20130429210536.7e006803@stein>
	<6f72ac39eb83f2835cb986629d38c646.squirrel@www.dirwiz.net>
	<641a56688770fe1d26474d9132aac52c.squirrel@www.dirwiz.net>
	<20130601151053.31bcf4c0@stein>
	<dab533214e5d8f92773daf988c1681fb.squirrel@www.dirwiz.net>
	<20130608120507.7139c724@stein>
Date: Sat, 8 Jun 2013 08:29:12 -0400
Subject: Re: firewire_sbp2 (solved)
From: "Eric Nichols (DirWiz)" <eric@dirwiz.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: krh@bitplanet.net, linux1394-devel@lists.sourceforge.net

On Sat, June 8, 2013 6:05 am, Stefan Richter wrote:
> On Jun 07 Eric Nichols (DirWiz) wrote:
>> On Sat, June 1, 2013 9:10 am, Stefan Richter wrote:
>> > Or perhaps you need to let the kernel skip the START STOP UNIT altoget=
her
>> > during shutdown.  You can force this by
>> > # echo 0 >
>> > /sys/bus/firewire/drivers/firewire_sbp2/*/*/*/*/scsi_disk/*/manage_sta=
rt_stop
>> > if the Drobo is the only FireWire disk, or by
>> > # for x in
>> > /sys/bus/firewire/drivers/firewire_sbp2/*/*/*/*/scsi_disk/*/manage_sta=
rt_stop;
>> > do echo 0 > $x; done
>> > if you have multiple FireWire disks.
> [...]
>> First option: 0x20 didn't work did a cold boot, then a warm boot and got
>> the original results with no workarounds..
>>
>> Second option: I honestly can't find the path.  The closest I got was:
>> /sys/bus/firewire/drivers/sbp2
>
> Oh, sorry, the name of firewire-sbp2 which appears under
> /sys/bus/firewire/drivers/ has been changed in the meantime.  (This
> happened in kernel 3.4 in the context of some kernel log related
> changes.)  The rest of the path should still be the same; let's see below.
>
>> My original option 0x10 does work, it's not perfect but seems stable.  I=
 did
>> a
>> bit more digging and found the following (if this helps?)
>>
>> /sys/bus/firewire/devices/fw1/vendor_name
>> Drobo
>>
>> Doing a bit more digging I was able to dump the directory data of
>> /sys/bus/firewire/devices/fw1:
>>
>> *** ./uevent
>> MAJOR=3D252
>> MINOR=3D1
>> DEVNAME=3Dfw1
>> *** ./dev
>> 252:1
>> *** ./config_rom
>> Q	^D^D4931#M-02^@^Bb^Z^@5^F"^BIM-m^G^@M-@M-^C^@^L^P^A^@	^E^@^@M-=
^A^@^@^A^Kb^Z^@^C^F^@^@M-^A
>
> This is a binary file; could you send this as file attachment?  Or better
> yet, you could produce an annotated hex-dump from it with a python script
> called "crpp" from https://user.in-berlin.de/~s5r6/linux1394/utils/ (i.e.
> "crpp < /sys/bus/firewire/devices/fw1/config_rom") and post this output.
>
> [...]
>> *** ./fw1.0/host4/target4:0:0/4:0:0:0/scsi_disk/4:0:0:0/manage_start_stop
>> 1
>
> There it is.  If this is switched to 0, then the sd driver will not
> generate a START STOP UNIT (with parameters to put the device into stopped
> state) at the next shutdown.  Hence,
> # echo 0 >
> /sys/bus/firewire/drivers/sbp2/*/*/*/*/scsi_disk/*/manage_start_stop
> (The leftmost asterisk would resolve to fw1.0 if there is only one
> FireWire controller and only one FireWire disk.  The other asterisks
> resolve to different names from session to session, depending on the
> number of present SCSI and SATA devices and order of their discovery.)
> --
> Stefan Richter
> -=3D=3D=3D=3D=3D-=3D=3D=3D-=3D -=3D=3D- -=3D---
> http://arcgraph.de/sr/
>

Ok more data.  Managed to set all of the manage_start_stop to 0 and got the
same result screen shot below.  I also have your dump (further down)

Loading, please wait...
[   13.028037] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
[   13.100842] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
[   18.300048] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
[   18.372835] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
[   23.572029] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
[   23.644832] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
[   28.844045] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
[   28.916839] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
[   34.116038] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
[   34.188851] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
[   39.388059] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
[   39.460882] firewire_sbp2: fw1.0: failed to login to LUN 0000
[   39.529584] firewire_sbp2: fw1.0: orb reply timed out, rcode=3D0x11
[   39.602400] firewire_sbp2: fw1.0: failed to login to LUN 0002
Gave up waiting for root device.  Common problems:
 - Boot args (cat /proc/cmdline)
   - Check rootdelay=3D (did the system wait long enough?)
   - Check root=3D (did the system wait for the right device?)
 - Missing modules (cat /proc/modules; ls /dev)
ALERT!  /dev/disk/by-uuid/40897285-a7e5-4c33-a979-dc1e5118182c does not exi=
st.


               ROM header and bus information block
               ------------------------------------------------------------=
-----
400  04040951  bus_info_length 4, crc_length 4, crc 2385
404  31333934  bus_name "1394"
408  0032b023  irmc 0, cmc 0, isc 0, bmc 0, pmc 0, cyc_clk_acc 50,
               max_rec 11 (4096), max_rom 0, gen 2, spd 3 (S800)
40c  001a6202  company_id 001a62     |
410  02220635  device_id 0202220635  | EUI-64 001a620202220635

               root directory
               ------------------------------------------------------------=
-----
414  0007ed49  directory_length 7, crc 60745
418  0c0083c0  node capabilities per IEEE 1394
41c  09000110  (immediate value)
420  81000005  --> descriptor leaf at 434
424  0b010000  (immediate value)
428  03001a62  vendor
42c  81000006  --> descriptor leaf at 444
430  d100000a  --> unit directory at 458

               descriptor leaf at 434
               ------------------------------------------------------------=
-----
434  00038f0c  leaf_length 3, crc 36620
438  00000000  textual descriptor
43c  00000000  minimal ASCII
440  4f484349  "OHCI"

               descriptor leaf at 444
               ------------------------------------------------------------=
-----
444  00045747  leaf_length 4, crc 22343
448  00000000  textual descriptor
44c  00000000  minimal ASCII
450  44726f62  "Drob"
454  6f000000  "o"

               unit directory at 458
               ------------------------------------------------------------=
-----
458  0013c2ec  directory_length 19, crc 49900
45c  1200609e  specifier id: INCITS
460  13010483  version: SBP-2
464  5400c000  --> SBP-2 management agent CSR at fffff0030000
468  3a000a09  SBP-2 unit char.: mgt_ORB_timeout 5s, ORB_size 9 quadlets
46c  3d00001e  SBP-2 reconnect timeout: max_reconnect_hold 31s
470  3800609e  SBP-2 command set spec id: INCITS
474  390104d8  SBP-2 command set: SCSI Primary Commands 2 and related stand=
ards
478  21000001  SBP-2 revision 1 =3D SBP-3
47c  3b000000  SBP-2 command set revision
480  3a000a09  SBP-2 unit char.: mgt_ORB_timeout 5s, ORB_size 9 quadlets
484  17000002  model
488  81000008  --> descriptor leaf at 4a8
48c  3c010200  SBP-2 firmware revision 010200
490  14400000  SBP-2 logical unit number: ordered 1, type Disk, lun 0000
494  81000009  --> descriptor leaf at 4b8
498  14400001  SBP-2 logical unit number: ordered 1, type Disk, lun 0001
49c  8100001e  --> descriptor leaf at 514
4a0  14400002  SBP-2 logical unit number: ordered 1, type Disk, lun 0002
4a4  81000033  --> descriptor leaf at 570

               descriptor leaf at 4a8
               ------------------------------------------------------------=
-----
4a8  00035c26  leaf_length 3, crc 23590
4ac  00000000  textual descriptor
4b0  00000000  minimal ASCII
4b4  52657632  "Rev2"

               descriptor leaf at 4b8
               ------------------------------------------------------------=
-----
4b8  00165fd6  leaf_length 22, crc 24534
4bc  00000000  textual descriptor
4c0  00000000  minimal ASCII
4c4  4d46473a  "MFG:"
4c8  44415441  "DATA"
4cc  2d524f42  "-ROB"
4d0  4f544943  "OTIC"
4d4  533b4d44  "S;MD"
4d8  4c3a4452  "L:DR"
4dc  4f424f3b  "OBO;"
4e0  434d443a  "CMD:"
4e4  5342503b  "SBP;"
4e8  434c4153  "CLAS"
4ec  533a4449  "S:DI"
4f0  534b3b44  "SK;D"
4f4  45534352  "ESCR"
4f8  49505449  "IPTI"
4fc  4f4e3a44  "ON:D"
500  61746120  "ata "
504  526f626f  "Robo"
508  74696373  "tics"
50c  2044726f  " Dro"
510  626f0000  "bo"

               descriptor leaf at 514
               ------------------------------------------------------------=
-----
514  00165fd6  leaf_length 22, crc 24534
518  00000000  textual descriptor
51c  00000000  minimal ASCII
520  4d46473a  "MFG:"
524  44415441  "DATA"
528  2d524f42  "-ROB"
52c  4f544943  "OTIC"
530  533b4d44  "S;MD"
534  4c3a4452  "L:DR"
538  4f424f3b  "OBO;"
53c  434d443a  "CMD:"
540  5342503b  "SBP;"
544  434c4153  "CLAS"
548  533a4449  "S:DI"
54c  534b3b44  "SK;D"
550  45534352  "ESCR"
554  49505449  "IPTI"
558  4f4e3a44  "ON:D"
55c  61746120  "ata "
560  526f626f  "Robo"
564  74696373  "tics"
568  2044726f  " Dro"
56c  626f0000  "bo"

               descriptor leaf at 570
               ------------------------------------------------------------=
-----
570  00165fd6  leaf_length 22, crc 24534
574  00000000  textual descriptor
578  00000000  minimal ASCII
57c  4d46473a  "MFG:"
580  44415441  "DATA"
584  2d524f42  "-ROB"
588  4f544943  "OTIC"
58c  533b4d44  "S;MD"
590  4c3a4452  "L:DR"
594  4f424f3b  "OBO;"
598  434d443a  "CMD:"
59c  5342503b  "SBP;"
5a0  434c4153  "CLAS"
5a4  533a4449  "S:DI"
5a8  534b3b44  "SK;D"
5ac  45534352  "ESCR"
5b0  49505449  "IPTI"
5b4  4f4e3a44  "ON:D"
5b8  61746120  "ata "
5bc  526f626f  "Robo"
5c0  74696373  "tics"
5c4  2044726f  " Dro"
5c8  626f0000  "bo"






