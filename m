From: Olaf Hering <olh@suse.de>
Subject: sbp2util_allocate_write_request_packet errors in 2.4.20pre11
Message-ID: <20021101192911.A24592@suse.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov  1 10:33:45 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Any ideas what that means?

Nov  1 19:14:58 ibook kernel: ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
Nov  1 19:14:58 ibook kernel: ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
Nov  1 19:15:28 ibook kernel: ieee1394: sbp2: aborting sbp2 command
Nov  1 19:15:28 ibook kernel: Write (10) 00 02 10 00 40 00 00 10 00
Nov  1 19:18:44 ibook kernel: ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
Nov  1 19:18:44 ibook kernel: ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
Nov  1 19:19:14 ibook kernel: ieee1394: sbp2: aborting sbp2 command
Nov  1 19:19:14 ibook kernel: Write (10) 00 00 cb c0 20 00 00 08 00
Nov  1 19:19:16 ibook kernel: ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
Nov  1 19:19:16 ibook kernel: ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
Nov  1 19:19:46 ibook kernel: ieee1394: sbp2: aborting sbp2 command
Nov  1 19:19:46 ibook kernel: Write (10) 00 00 a4 56 a8 00 00 18 00
Nov  1 19:19:51 ibook kernel: ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
Nov  1 19:19:51 ibook kernel: ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
Nov  1 19:20:21 ibook kernel: ieee1394: sbp2: aborting sbp2 command
Nov  1 19:20:21 ibook kernel: Write (10) 00 00 e8 4b 38 00 00 18 00
Nov  1 19:20:26 ibook kernel: ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
Nov  1 19:20:26 ibook kernel: ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
Nov  1 19:20:56 ibook kernel: ieee1394: sbp2: aborting sbp2 command
Nov  1 19:20:56 ibook kernel: Write (10) 00 00 c8 51 50 00 00 10 00
Nov  1 19:21:34 ibook kernel: ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
Nov  1 19:21:34 ibook kernel: ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
Nov  1 19:22:04 ibook kernel: ieee1394: sbp2: aborting sbp2 command
Nov  1 19:22:04 ibook kernel: Write (10) 00 00 f6 9c 70 00 00 08 00
Nov  1 19:22:11 ibook kernel: ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
Nov  1 19:22:11 ibook kernel: ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
Nov  1 19:22:41 ibook kernel: ieee1394: sbp2: aborting sbp2 command
Nov  1 19:22:41 ibook kernel: Write (10) 00 01 e0 91 b8 00 00 30 00
Nov  1 19:22:41 ibook kernel: ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
Nov  1 19:22:41 ibook kernel: ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
Nov  1 19:23:11 ibook kernel: ieee1394: sbp2: aborting sbp2 command
Nov  1 19:23:11 ibook kernel: Write (10) 00 00 64 06 e8 00 00 08 00
Nov  1 19:24:07 ibook kernel: ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
Nov  1 19:24:07 ibook kernel: ieee1394: sbp2: sbp2util_allocate_write_request_packet failed


This is on an ibook2 600mhz.
kernel compilation on internal hd and a (huge 2.5) bk pull on the FW
drive.

ibook:~ # cat /proc/bus/ieee1394/devices
Node[00:1023]  GUID[00000000100036e0]:
  Vendor ID: `"DViCO" ' [0x000104]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0)
    LSPD(2) MAX_REC(2048) CYC_CLK_ACC(255)
  Unit Directory 0:
    Vendor/Model ID: "DViCO"  [000104] / MOMOBAY CX-1 [001010]
    Software Specifier ID: 00609e
    Software Version: 010483
    Driver: SBP2 Driver
    Length (in quads): 7
Node[01:1023]  GUID[00000000fe8574cc]:
  Vendor ID: `Linux OHCI-1394' [0x000000]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(8)
    LSPD(2) MAX_REC(2048) CYC_CLK_ACC(0)
  Host Node Status:
    Host Driver     : ohci1394
    Nodes connected : 2
    Nodes active    : 2
    SelfIDs received: 2
    Irm ID          : [01:1023]
    BusMgr ID       : [01:1023]
    In Bus Reset    : no
    Root            : yes
    Cycle Master    : yes
    IRM             : yes
    Bus Manager     : yes
ibook:~ # lspci
00:0b.0 Host bridge: Apple Computer Inc. UniNorth/Pangea AGP
00:10.0 VGA compatible controller: ATI Technologies Inc Rage Mobility M3 AGP 2x (rev 02)
10:0b.0 Host bridge: Apple Computer Inc. UniNorth/Pangea PCI
10:17.0 Class ff00: Apple Computer Inc. KeyLargo/Pangea Mac I/O
10:18.0 USB Controller: Apple Computer Inc. KeyLargo/Pangea USB
10:19.0 USB Controller: Apple Computer Inc. KeyLargo/Pangea USB
20:0b.0 Host bridge: Apple Computer Inc. UniNorth/Pangea Internal PCI
20:0e.0 FireWire (IEEE 1394): Apple Computer Inc. UniNorth/Pangea FireWire
20:0f.0 Ethernet controller: Apple Computer Inc. UniNorth/Pangea GMAC (Sun GEM)
ibook:~ # df -hT
Filesystem    Type    Size  Used Avail Use% Mounted on
/dev/hda11    ext2    8.2G  7.7G   98M  99% /
/dev/hda13    ext2    3.7G  3.1G  453M  88% /home
shmfs          shm    313M  784k  312M   1% /dev/shm
/dev/sda2     ext2     19G   13G  6.1G  67% /mnt


I got that one earlier, with ext2 errors as result, while extracting the
linux-2.4.19.tar.bz2 on the FW drive.


-- 
 $ man Notes

BUGS
       You need http://www.sauerstoff-laden.de/ soon...



