From: Gerald Britton <gbritton@doomcom.org>
Subject: sbp2 broken
Message-ID: <20021121155801.A7909@nevermore.toe.doomcom.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Nov 21 12:59:01 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Recent snapshots seem to have a broken sbp2 driver.  When i insert my
cardbus 1394 card the ohci1394 driver autoloads and things seem good, I
plugin a sony camcorder, i can use it fine with dv1394, etc.  I plugin a
OXF911 based ide device and sbp2 loads but fails to initalize.

I'm using 2.4.20-rc-ac series kernels with current snapshots from SVN.

lsmod shows it stuck:
sbp2                   19104 (initializing)

dmesg displays this when the card and device are insertted:
PCI: Enabling device 03:00.0 (0000 -> 0002)
ohci1394: $Rev$ Ben Collins <bcollins@debian.org>
PCI: Setting latency timer of device 03:00.0 to 64
ohci1394_0: OHCI-1394 1.1 (PCI): IRQ=[9]  MMIO=[28800000-288007ff]  Max
Packet=[2048]
ieee1394: Host added: ID:BUS[00:1023]  GUID[0001fb001c190075]  [Unknown]
(Linux OHCI-1394)
ieee1394: Host is IRM but not root, resetting
ieee1394: Node added: ID:BUS[00:1023]  GUID[00d04b0000001268]  [Unknown]
(Oxford Semiconductor Ltd.   )
ieee1394: Node 00:1023 changed to 01:1023
SCSI subsystem driver Revision: 1.00
ieee1394: sbp2: Logged into SBP-2 device

It appears to be stuck in sbp2_agent_reset() in one of these down()'s:

        if (wait) {
                down(&packet->state_change);
                down(&packet->state_change);
        }

Anyone else seen this or have a fix?

				-- Gerald



