From: Troy Benjegerdes <hozer@hozed.org>
Subject: isight
Message-ID: <20030717232223.GD13390@kalmia.hozed.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 17 16:24:26 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net

I just got ahold of an isight, and I'm trying to see if it will work.

Machine: Dual powermac G4/450

firewire chip:
11:0a.0 FireWire (IEEE 1394): Texas Instruments TSB12LV26 IEEE-1394
Controller (Link)

kernel: linuxppc_2_4_benh (2.4.21-ben1)

ieee1394 drivers: latest linux-2.4 svn

dmesg output:

ohci1394: $Rev: 1005 $ Ben Collins <bcollins@debian.org>
ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[63]  MMIO=[80080000-800807ff]  Max
Packet=[2048]
ieee1394: Host added: ID:BUS[0-00:1023]  GUID[003065fffe7bb65a]
raw1394: /dev/raw1394 device initialized
video1394: Installed video1394 module
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[000a270004068506]
ieee1394: unsolicited response packet received - np
ieee1394: contents: ffc10920 ffc00000 00000000 fb961184
ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ieee1394: Node removed: ID:BUS[0-00:1023]  GUID[000a270004068506]
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[000a270004068506]
ieee1394: unsolicited response packet received - np
ieee1394: contents: ffc11520 ffc00000 00000000 d5021194
ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ieee1394: Node removed: ID:BUS[0-00:1023]  GUID[000a270004068506]
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: NodeMgr: hotplug policy returned -2
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[000a270004068506]
ieee1394: unsolicited response packet received - np
ieee1394: contents: ffc12120 ffc00000 00000000 89901194



/proc/bus/ieee1394/devices:

Node[01:1023]  GUID[003065fffe7bb65a]:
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
Node[00:1023]  GUID[000a270004068506]:
  Vendor ID: `Apple Computer, Inc.' [0x080007]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(1)
    LSPD(2) MAX_REC(128) CYC_CLK_ACC(100)
  Logical Unit Directory 0:
    Software Specifier ID: 00a02d
    Software Version: 000102
    Driver: raw1394 Driver
    Length (in quads): 1
  Unit Directory 0:
    Software Specifier ID: 00a02d
    Software Version: 000102
    Driver: raw1394 Driver
    Length (in quads): 0
  Unit Directory 1:
    Vendor/Model ID: Apple Computer, Inc. [080007] / iSight [000008]
    Software Specifier ID: 000a27
    Software Version: 000010
    Length (in quads): 1
  Unit Directory 2:
    Vendor/Model ID: Apple Computer, Inc. [080007] / iSight [000008]
    Software Specifier ID: 000a27
    Software Version: 000011
    Length (in quads): 5
  Unit Directory 3:
    Vendor/Model ID: Apple Computer, Inc. [080007] / iSight [000008]
    Software Specifier ID: 000a27
    Software Version: 000012
    Length (in quads): 1

-- 
--------------------------------------------------------------------------
Troy Benjegerdes                'da hozer'                hozer@drgw.net   

Somone asked my why I work on this free (http://www.fsf.org/philosophy/)
software stuff and not get a real job. Charles Shultz had the best answer:

"Why do musicians compose symphonies and poets write poems? They do it
because life wouldn't have any meaning for them if they didn't. That's why
I draw cartoons. It's my life." -- Charles Shultz



