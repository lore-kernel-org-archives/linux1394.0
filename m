Message-ID: <20040511212420.34188.qmail@web40602.mail.yahoo.com>
From: =?iso-8859-1?q?Chris=20Rankin?= <rankincj@yahoo.com>
Subject: 'Badness" in Linux 2.6.6 SBP-2
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May 11 14:25:09 2004
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net

Hi,

My FireWire drive really doesn't like the SBP-2 module
in Linux 2.6.6, although the USB2 support works OK.

SCSI subsystem initialized
ieee1394: Error parsing configrom for node 0-01:1023
ieee1394: Error parsing configrom for node 0-02:1023
ieee1394: unsolicited response packet received - no
tlabel match
ieee1394: The root node is not cycle master capable;
selecting a new root node and resetting...
ieee1394: Error parsing configrom for node 0-00:1023
ieee1394: Node added: ID:BUS[0-01:1023] 
GUID[0050770e00000073]
ieee1394: Node changed: 0-01:1023 -> 0-02:1023
ieee1394: unsolicited response packet received - no
tlabel match
ieee1394: Node suspended: ID:BUS[0-00:1023] 
GUID[0050c500001076df]
sbp2: $Rev: 1205 $ Ben Collins <bcollins@debian.org>
scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-01:1023: Max speed [S400] - Max
payload [2048]
  Vendor: ST320420  Model: A                 Rev:     
  Type:   Direct-Access                      ANSI SCSI
revision: 06
SCSI device sda: 39851760 512-byte hdwr sectors (20404
MB)
sda: asking for cache data failed
sda: assuming drive cache: write through
 sda:<3>ieee1394: sbp2: aborting sbp2 command
Read (10) 00 00 00 00 00 00 00 08 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: reset requested
ieee1394: sbp2: Generating sbp2 fetch agent reset
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: reset requested
ieee1394: sbp2: Generating sbp2 fetch agent reset
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: reset requested
ieee1394: sbp2: Generating sbp2 fetch agent reset
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
scsi: Device offlined - not ready after error
recovery: host 0 channel 0 id 0 lun 0
SCSI error : <0 0 0 0> return code = 0x50000
end_request: I/O error, dev sda, sector 0
Buffer I/O error on device sda, logical block 0
scsi0 (0:0): rejecting I/O to offline device
Buffer I/O error on device sda, logical block 0
 unable to read partition table
Attached scsi disk sda at scsi0, channel 0, id 0, lun
0
process `dig' is using obsolete setsockopt
SO_BSDCOMPAT
ieee1394: Error parsing configrom for node 0-00:1023
ieee1394: Node changed: 0-02:1023 -> 0-01:1023
ieee1394: Node suspended: ID:BUS[0-01:1023] 
GUID[0050770e00000073]
sd 0:0:0:0: Illegal state transition offline->cancel
Badness in scsi_device_set_state at
drivers/scsi/scsi_lib.c:1640
Call Trace:
 [<f8eb2c0e>] scsi_device_set_state+0xbe/0x10b
[scsi_mod]
 [<f8eadd32>] scsi_device_cancel+0x29/0xf4 [scsi_mod]
 [<f8eadec9>] scsi_device_cancel_cb+0x0/0x1c
[scsi_mod]
 [<c01e42e4>] device_for_each_child+0x3e/0x6e
 [<f8eadf1b>] scsi_host_cancel+0x36/0xab [scsi_mod]
 [<f8eadec9>] scsi_device_cancel_cb+0x0/0x1c
[scsi_mod]
 [<f8aff27b>] hpsb_node_write+0x49/0x55 [ieee1394]
 [<f8eadfab>] scsi_remove_host+0x1b/0x5c [scsi_mod]
 [<f8b93dae>] sbp2_remove_device+0x1db/0x1f4 [sbp2]
 [<f8b93546>] sbp2_remove+0x24/0x2e [sbp2]
 [<c01e5052>] device_release_driver+0x64/0x66
 [<f8afe9f7>] nodemgr_suspend_ne+0xf1/0x117 [ieee1394]
 [<f8afec4d>] nodemgr_probe_ne+0x6a/0x9e [ieee1394]
 [<f8afecd3>] nodemgr_node_probe+0x52/0x9d [ieee1394]
 [<f8aff085>] nodemgr_host_thread+0x16e/0x1a1
[ieee1394]
 [<f8afef17>] nodemgr_host_thread+0x0/0x1a1 [ieee1394]
 [<c01042a9>] kernel_thread_helper+0x5/0xb

sd 0:0:0:0: Illegal state transition offline->cancel
Badness in scsi_device_set_state at
drivers/scsi/scsi_lib.c:1640
Call Trace:
 [<f8eb2c0e>] scsi_device_set_state+0xbe/0x10b
[scsi_mod]
 [<f8eb4dcd>] scsi_remove_device+0x1f/0xb1 [scsi_mod]
 [<f8eb42ac>] scsi_forget_host+0x37/0x63 [scsi_mod]
 [<f8eadfbb>] scsi_remove_host+0x2b/0x5c [scsi_mod]
 [<f8b93dae>] sbp2_remove_device+0x1db/0x1f4 [sbp2]
 [<f8b93546>] sbp2_remove+0x24/0x2e [sbp2]
 [<c01e5052>] device_release_driver+0x64/0x66
 [<f8afe9f7>] nodemgr_suspend_ne+0xf1/0x117 [ieee1394]
 [<f8afec4d>] nodemgr_probe_ne+0x6a/0x9e [ieee1394]
 [<f8afecd3>] nodemgr_node_probe+0x52/0x9d [ieee1394]
 [<f8aff085>] nodemgr_host_thread+0x16e/0x1a1
[ieee1394]
 [<f8afef17>] nodemgr_host_thread+0x0/0x1a1 [ieee1394]
 [<c01042a9>] kernel_thread_helper+0x5/0xb

usb 4-6: new high speed USB device using address 2
Initializing USB Mass Storage driver...
scsi1 : SCSI emulation for USB Mass Storage devices
  Vendor: ST320420  Model: A                 Rev: 3.12
  Type:   Direct-Access                      ANSI SCSI
revision: 02
SCSI device sdb: 39851761 512-byte hdwr sectors (20404
MB)
sdb: assuming drive cache: write through
 sdb: sdb1 sdb2 sdb3 sdb4
Attached scsi disk sdb at scsi1, channel 0, id 0, lun
0
USB Mass Storage device found at 2
usbcore: registered new driver usb-storage
USB Mass Storage support registered.

My kernel is vanilla 2.6.6, SMP, 1 GB RAM, gcc-3.2.3.
And YES, I am running the NVidia driver but I really
doubt that it's interacting with the SCSI subsystem.

Cheers,
Chris

P.S. The SBP-2 module didn't release the /dev/sda
drive when it failed, either:

$ cat /proc/scsi/scsi
Attached devices:
Host: scsi0 Channel: 00 Id: 00 Lun: 00
  Vendor: ST320420 Model: A                Rev:
  Type:   Direct-Access                    ANSI SCSI
revision: 06
Host: scsi1 Channel: 00 Id: 00 Lun: 00
  Vendor: ST320420 Model: A                Rev: 3.12
  Type:   Direct-Access                    ANSI SCSI
revision: 02

$ cat /proc/scsi/usb-storage/1
   Host scsi1: usb-storage
       Vendor: Prolific Technology Inc.
      Product: ATAPI-6 Bridge Controller
Serial Number: 73
     Protocol: Transparent SCSI
    Transport: Bulk
       Quirks:




	
	
		
____________________________________________________________
Yahoo! Messenger - Communicate instantly..."Ping" 
your friends today! Download Messenger Now 
http://uk.messenger.yahoo.com/download/index.html



