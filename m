Message-ID: <418C8171.90404@berkeley.edu>
From: Kyle <kylepablo@berkeley.edu>
MIME-Version: 1.0
Subject: firewire module issues w/ kernel 2.6...
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov  6 00:01:36 2004
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

hello,

I am using kernel 2.6.8-1.521, fedora core 2 kernel...i have had 
firewire issues ever since leaving the 2.4 kernel...the device would die 
and i would get "rejecting dead scsi device" etc...the node would keep 
changing too...it would go from /dev/sda1 to sdb1, sdc1 sdd1 etc....this 
my dump:

ohci1394: fw-host0: SelfID received, but NodeID invalid (probably new 
bus reset occurred): 0000FFC0
ieee1394: Error parsing configrom for node 0-00:1023
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
ieee1394: Node resumed: ID:BUS[0-00:1023]  GUID[0001a33000002163]
scsi10 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
Vendor: WDC WD12  Model: 00BB-00CJA1       Rev: 0.01
Type:   Direct-Access                      ANSI SCSI revision: 02
SCSI device sdb: 234441648 512-byte hdwr sectors (120034 MB)
SCSI device sdb: drive cache: write through
sdb: sdb1
Attached scsi disk sdb at scsi10, channel 0, id 0, lun 0
Attached scsi generic sg0 at scsi10, channel 0, id 0, lun 0,  type 0
kjournald starting.  Commit interval 5 seconds
EXT3 FS on sdb1, internal journal
EXT3-fs: recovery complete.
EXT3-fs: mounted filesystem with ordered data mode.
ieee1394: Reconnected to SBP-2 device
ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[0001a33000002163]
scsi10 (0:0): rejecting I/O to device being removed
scsi10 (0:0): rejecting I/O to device being removed
Buffer I/O error on device sdb1, logical block 1552
lost page write due to I/O error on sdb1
Aborting journal on device sdb1.
journal commit I/O error
scsi10 (0:0): rejecting I/O to device being removed
Buffer I/O error on device sdb1, logical block 17760325
lost page write due to I/O error on sdb1
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
scsi10 (0:0): rejecting I/O to dead device
ext3_abort called.
EXT3-fs abort (device sdb1): ext3_journal_start: Detected aborted journal
Remounting filesystem read-only
scsi10 (0:0): rejecting I/O to dead device
EXT3-fs error (device sdb1): ext3_find_entry: reading directory #8880342 
offset 0

if anyone could figure out the problem, i'd be grateful...i filed a 
report on bugzilla.redhat.com ...number 126162 
<https://bugzilla.redhat.com/bugzilla/show_bug.cgi?id=126162> .

Kyle



