From: Olaf Hering <olh@suse.de>
Subject: unsolicited response packet received - np
Message-ID: <20030518202317.GA1119@suse.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May 18 13:24:06 2003
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

is that just debug? I got that during compiling on a 60gb FW drive, it
was busy the last 24 hours, gentoo...

Hmm, np == no problem? ;)

olaf@ibook:~> grep -A1 unsolicited /dev/shm/allmessages 
May 18 06:45:31 ibook kernel: ieee1394: unsolicited response packet received - np
May 18 06:45:31 ibook kernel: ieee1394: contents: ffc1f920 ffc00000 00000000 b6f45194

May 18 21:30:45 ibook kernel: ieee1394: unsolicited response packet received - np
May 18 21:30:45 ibook kernel: ieee1394: contents: ffc14120 ffc00000 00000000 ce305194

olaf@ibook:~> cat /proc/bus/ieee1394/devices 
Node[00:1023]  GUID[0000000000038f29]:
  Vendor ID: `Oxford Semiconductor Ltd.   ' [0x0001d2]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0)
    LSPD(0) MAX_REC(64) CYC_CLK_ACC(255)
  Unit Directory 0:
    Vendor/Model ID: Oxford Semiconductor Ltd.    [0001d2] / OXFORD IDE Device LUN 0  [42a258]
    Software Specifier ID: 00609e
    Software Version: 010483
    Driver: SBP2 Driver
    Length (in quads): 8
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
    BusMgr ID       : [63:1023]
    In Bus Reset    : no
    Root            : yes
    Cycle Master    : yes
    IRM             : yes
    Bus Manager     : no
olaf@ibook:~> cat /proc/scsi/scsi /proc/version 
Attached devices: 
Host: scsi0 Channel: 00 Id: 00 Lun: 00
  Vendor: IC35L060 Model: AVER07-0         Rev:     
  Type:   Direct-Access                    ANSI SCSI revision: 06
Linux version 2.4.20-ibook (builds@ibook) (gcc version 3.2.3) #7 Sam Mai 17 17:29:25 CEST 2003

This is revision 931.

Gruss Olaf

-- 
USB is for mice, FireWire is for men!



