From: Bill Fink <billfink@mindspring.com>
Subject: Re: image capture and hubs
Message-Id: <20030716204723.16ac1730.billfink@mindspring.com>
In-Reply-To: <1058363879.24319.93.camel@dan>
References: <LCEIIHMNDMMNBIKJGOEKIEIIDMAA.matt.pujol@lsil.com>
	<1056039562.6045.7079.camel@stevek>
	<1058191943.19313.33.camel@dan>
	<20030715200132.3336b8a4.billfink@mindspring.com>
	<1058315373.12833.5.camel@stevek.acms.com>
	<20030715215352.7285c4a7.billfink@mindspring.com>
	<1058363879.24319.93.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 16 17:48:17 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: kinnebergsteve@acmsystems.com, mattp@lsil.com, kberg@pobox.com, Daniel.A.Christian@NASA.gov, linux1394-devel@lists.sourceforge.net

Hi Dan,

On 16 Jul 2003, Dan Dennedy wrote:

> On Tue, 2003-07-15 at 21:53, Bill Fink wrote:
> 
> > At first glance that does seem to be an improvement.  I just did an
> > svn update to version 1001, and I no longer get stuck in a bus reset
> > loop if the DV device is powered on when I load the IEEE1394 drivers.
> > However there seems to still be some weird interaction with the sbp2
> > driver.  In the scenario I just described, if I run rescan-scsi-bus.sh,
> > it won't detect my FireWire disk.  If I power off the DV device and
> > then run rescan-scsi-bus.sh again, it will then find the FireWire
> > disk.  I can then power on the DV device again and all is in a working
> > state.
> 
> Thanks, Bill. Would you mind sending us the output of
> /proc/bus/ieee1394/devices and dmesg after these steps?

In trying to reproduce the problem, it of course behaved somewhat
differently, that is broken in a different manner.  Loading the
IEEE device drivers with the DV device powered on, dmesg outputs:

ohci1394: $Rev: 1001 $ Ben Collins <bcollins@debian.org>
ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[63]  MMIO=[80080000-800807ff]  Max Packet=[2048]
ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting...
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[00d04b20204027a1]
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: Node added: ID:BUS[0-01:1023]  GUID[08004603004e90a4]
ieee1394: Host added: ID:BUS[0-02:1023]  GUID[003065fffeeb324a]
raw1394: /dev/raw1394 device initialized
sbp2: $Rev: 1001 $ Ben Collins <bcollins@debian.org>
scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
blk: queue dc47c618, I/O limit 4095Mb (mask 0xffffffff)
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: sbp2_set_busy_timeout error
ieee1394: sbp2: Node[00:1023]: Max speed [S400] - Max payload [2048]
video1394: Installed video1394 module

/proc/bus/ieee1394/devices contains:

Node[00:1023]  GUID[00d04b20204027a1]:
  Vendor ID: `LaCie Group SA  ' [0x00d04b]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0)
    LSPD(0) MAX_REC(64) CYC_CLK_ACC(255)
  Unit Directory 0:
    Vendor/Model ID: LaCie Group SA   [00d04b] / LaCie 1394 Disk drive LUN 0  [000000]
    Software Specifier ID: 00609e
    Software Version: 010483
    Driver: SBP2 Driver
    Length (in quads): 8
Node[01:1023]  GUID[08004603004e90a4]:
  Vendor ID: `Sony' [0x080046]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
    LSPD(0) MAX_REC(32) CYC_CLK_ACC(100)
  Unit Directory 0:
    Software Specifier ID: 00a02d
    Software Version: 010001
    Driver: raw1394 Driver
    Length (in quads): 0
Node[02:1023]  GUID[003065fffeeb324a]:
  Vendor ID: `Linux OHCI-1394' [0x000000]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
    LSPD(2) MAX_REC(2048) CYC_CLK_ACC(0)
  Host Node Status:
    Host Driver     : ohci1394
    Nodes connected : 3
    Nodes active    : 3
    SelfIDs received: 3
    Irm ID          : [02:1023]
    BusMgr ID       : [63:1023]
    In Bus Reset    : no
    Root            : yes
    Cycle Master    : yes
    IRM             : yes
    Bus Manager     : no

Running rescan-scsi-bus.sh produces:

Host adapter 0 (aic7xxx) found.
Host adapter 1 (sbp2_0) found.
Scanning for device 0 0 1 0 ...
OLD: Host: scsi0 Channel: 00 Id: 01 Lun: 00
      Vendor: QUANTUM  Model: XP34550S         Rev: LYK8
      Type:   Direct-Access                    ANSI SCSI revision: 02
Scanning for device 0 0 4 0 ...
OLD: Host: scsi0 Channel: 00 Id: 04 Lun: 00
      Vendor: UMAX     Model: Astra 1220S      Rev: V1.2
      Type:   Scanner                          ANSI SCSI revision: 02
Scanning for device 0 0 5 0 ...
OLD: Host: scsi0 Channel: 00 Id: 05 Lun: 00
      Vendor: IOMEGA   Model: ZIP 100          Rev: J.02
      Type:   Direct-Access                    ANSI SCSI revision: 02
Scanning for device 0 0 6 0 ...
OLD: Host: scsi0 Channel: 00 Id: 06 Lun: 00
      Vendor: iomega   Model: jaz 1GB          Rev: J.86
      Type:   Direct-Access                    ANSI SCSI revision: 02
Scanning for device 1 0 0 0 ...
NEW:

rescan-scsi-bus.sh gets stuck here.

After waiting a while, dmesg shows:

scsi singledevice 0 0 0 0
blk: queue dc47de18, I/O limit 4095Mb (mask 0xffffffff)
scsi singledevice 0 0 2 0
blk: queue dc47dc18, I/O limit 4095Mb (mask 0xffffffff)
scsi singledevice 0 0 3 0
scsi singledevice 0 0 7 0
blk: queue dc47d218, I/O limit 4095Mb (mask 0xffffffff)
scsi singledevice 1 0 0 0
ieee1394: sbp2: aborting sbp2 command
0x12 00 00 00 ff 00
  Vendor: ST380021  Model: A                 Rev: 3.05
  Type:   Direct-Access                      ANSI SCSI revision: 06
blk: queue dc448c18, I/O limit 4095Mb (mask 0xffffffff)
Attached scsi disk sdd at scsi1, channel 0, id 0, lun 0
ieee1394: sbp2: aborting sbp2 command
0x25 00 00 00 00 00 00 00 00 00

I then turnd off the DV device, causing rescan-scsi-bus.sh to
immediately complete with:

NEW: Host: scsi1 Channel: 00 Id: 00 Lun: 00
      Vendor: ST380021 Model: A                Rev: 3.05
      Type:   Direct-Access                    ANSI SCSI revision: 06
1 new device(s) found.
0 device(s) removed.

And dmesg showed:

ieee1394: sbp2: Reconnected to SBP-2 device
ieee1394: sbp2: Node[00:1023]: Max speed [S400] - Max payload [2048]
ieee1394: Node changed: 0-02:1023 -> 0-01:1023
ieee1394: Node removed: ID:BUS[0-01:1023]  GUID[08004603004e90a4]
ieee1394: sbp2: reset requested
ieee1394: sbp2: Generating sbp2 fetch agent reset
ieee1394: NodeMgr: hotplug policy returned -2
SCSI device sdd: 156301488 512-byte hdwr sectors (80026 MB)
 /dev/scsi/host1/bus0/target0/lun0: [mac] p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11
scsi singledevice 1 0 1 0
scsi singledevice 1 0 2 0
scsi singledevice 1 0 3 0
scsi singledevice 1 0 4 0
scsi singledevice 1 0 5 0
blk: queue dc448618, I/O limit 4095Mb (mask 0xffffffff)
scsi singledevice 1 0 6 0
scsi singledevice 1 0 7 0

The disk is then happy, as shown by the output from "pdisk -l /dev/sdd":

Partition map (with 512 byte blocks) on '/dev/sdd'
 #:                type name               length   base      ( size )
 1: Apple_partition_map Apple                  63 @ 1
 2:      Apple_Driver43*Macintosh_SL          128 @ 64
 3:    Apple_Driver_ATA*Macintosh_SL          128 @ 192
 4:      Apple_FWDriver Macintosh_SL          224 @ 320
 5:          Apple_Free Extra                 224 @ 544
 6:           Apple_HFS "gwiz's extra"   78150000 @ 768       ( 37.3G)
 7:           Apple_HFS "gwiz's extra2"  25165824 @ 78150768  ( 12.0G)
 8:     Apple_UNIX_SVR2 /bkup             8388608 @ 103316592 (  4.0G)
 9:     Apple_Bootstrap bootstrap           40960 @ 111705200 ( 20.0M)
10:     Apple_UNIX_SVR2 swap              2056192 @ 111746160 (1004.0M)
11:     Apple_UNIX_SVR2 /me2             42499135 @ 113802352 ( 20.3G)

Device block size=512, Number of Blocks=156301487 (74.5G)
DeviceType=0x1, DeviceId=0x1
Drivers-
1:  92 @ 64, type=0x1
2:  97 @ 192, type=0x701

At this point, /proc/bus/ieee1394/devices contains:

Node[00:1023]  GUID[00d04b20204027a1]:
  Vendor ID: `LaCie Group SA  ' [0x00d04b]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0)
    LSPD(0) MAX_REC(64) CYC_CLK_ACC(255)
  Unit Directory 0:
    Vendor/Model ID: LaCie Group SA   [00d04b] / LaCie 1394 Disk drive LUN 0  [000000]
    Software Specifier ID: 00609e
    Software Version: 010483
    Driver: SBP2 Driver
    Length (in quads): 8
Node[01:1023]  GUID[003065fffeeb324a]:
  Vendor ID: `Linux OHCI-1394' [0x000000]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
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

Turning the DV device back on results in the following from dmesg:

ieee1394: sbp2: Reconnected to SBP-2 device
ieee1394: sbp2: Node[00:1023]: Max speed [S400] - Max payload [2048]
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: Node added: ID:BUS[0-01:1023]  GUID[08004603004e90a4]
ieee1394: Node changed: 0-01:1023 -> 0-02:1023

And /proc/bus/ieee1394/devices then contains:

Node[00:1023]  GUID[00d04b20204027a1]:
  Vendor ID: `LaCie Group SA  ' [0x00d04b]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0)
    LSPD(0) MAX_REC(64) CYC_CLK_ACC(255)
  Unit Directory 0:
    Vendor/Model ID: LaCie Group SA   [00d04b] / LaCie 1394 Disk drive LUN 0  [000000]
    Software Specifier ID: 00609e
    Software Version: 010483
    Driver: SBP2 Driver
    Length (in quads): 8
Node[02:1023]  GUID[003065fffeeb324a]:
  Vendor ID: `Linux OHCI-1394' [0x000000]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
    LSPD(2) MAX_REC(2048) CYC_CLK_ACC(0)
  Host Node Status:
    Host Driver     : ohci1394
    Nodes connected : 3
    Nodes active    : 3
    SelfIDs received: 3
    Irm ID          : [02:1023]
    BusMgr ID       : [63:1023]
    In Bus Reset    : no
    Root            : yes
    Cycle Master    : yes
    IRM             : yes
    Bus Manager     : no
Node[01:1023]  GUID[08004603004e90a4]:
  Vendor ID: `Sony' [0x080046]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
    LSPD(0) MAX_REC(32) CYC_CLK_ACC(100)
  Unit Directory 0:
    Software Specifier ID: 00a02d
    Software Version: 010001
    Driver: raw1394 Driver
    Length (in quads): 0

This is identical to the initial output, except that the nodes are
now listed in the order 00, 02, 01, instead of 00, 01, 02.  At this
point both the DV device and SBP2 disk are working perfectly fine.

So having the DV device initially powered on seems to interfere in
some strange way with the SBP2 device.  Quite strange.

						-Bill



