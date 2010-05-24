Message-ID: <4BFAEAE5.6070402@s5r6.in-berlin.de>
Date: Mon, 24 May 2010 23:08:53 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: FireWire drivers changes in Linux 2.6.34
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

Hi all,

Linux kernel 2.6.34 has been released a week ago.  FireWire driver
updates in 2.6.34 include

firewire-core
  - fix "giving up on config rom for node id..." with some devices with
    bogus configuration ROM, notably Panasonic AG-DV2500 tape deck
  - fix Model_ID in modalias (sysfs variable and uevent)
  - more consistency checks in userspace driver interface
  - add FW_CDEV_IOC_GET_CYCLE_TIMER2 ioctl for choice of local clock
  - put <linux/firewire-*.h> files under MIT license
  - remove incomplete support of Bus_Time CSR

firewire-ohci
  - work around hardware that does not provide reliable cycle timer
    register access (ALi, NEC, VIA, TI TSB12LV22), needed for video
    reception timestamps and audio synchronization
  - add module parameter that allows ad hoc activation of quirk fixes
  - fix detection of maximum available IR and IT DMA contexts
  - fixes for local (loopback) requests

firedtv
  - DMA mapping fixes

ohci1394_earlyinit
  - fix boot crash regression

-- 
Stefan Richter
-=====-==-=- -=-= ==---
http://arcgraph.de/sr/



