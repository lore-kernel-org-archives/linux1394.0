Date: Sat, 10 Jun 2006 21:27:32 +0200
From: Olaf Hering <olh@suse.de>
Subject: sbp2 driver cannot handle hard disks going into power save mode
Message-ID: <20060610192732.GA5853@suse.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


Maxtor OneTouch III seems to be a new toy, google doesnt know about this problem.

https://bugzilla.novell.com/show_bug.cgi?id=183011

Description:  

The sbp2 driver cannot handle hard disks going into power save mode.

When connecting the disk to the system and mounting a file system I get in the
logs:

Jun  7 22:04:05 sigkill kernel: ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
Jun  7 22:04:05 sigkill kernel: ieee1394: Node added: ID:BUS[0-00:1023] GUID[0010b92100c8066f]
Jun  7 22:04:05 sigkill kernel: ieee1394: Node changed: 0-00:1023 -> 0-01:1023
Jun  7 22:04:06 sigkill syslog-ng[17605]: Changing permissions on special file /dev/xconsole
Jun  7 22:04:06 sigkill syslog-ng[17605]: Changing permissions on special file /dev/tty10
Jun  7 22:04:06 sigkill hwup: No module alias available
Jun  7 22:04:06 sigkill hwup: No module alias available
Jun  7 22:04:06 sigkill hwup: No module alias available
Jun  7 22:04:06 sigkill kernel: ieee1394: sbp2: Driver forced to serialize I/O (serialize_io=1)
Jun  7 22:04:06 sigkill kernel: ieee1394: sbp2: Try serialize_io=0 for better performance
Jun  7 22:04:06 sigkill kernel: scsi5 : SBP-2 IEEE-1394
Jun  7 22:04:08 sigkill kernel: ieee1394: sbp2: Logged into SBP-2 device
Jun  7 22:04:08 sigkill kernel: ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
Jun  7 22:04:08 sigkill kernel:   Vendor: Maxtor    Model: OneTouch III     Rev: 0325
Jun  7 22:04:08 sigkill kernel:   Type:   Direct-Access                     ANSI SCSI revision: 04
Jun  7 22:04:08 sigkill kernel: SCSI device sdc: 586114704 512-byte hdwr sectors (300091 MB)
Jun  7 22:04:08 sigkill kernel: sdc: Write Protect is off
Jun  7 22:04:08 sigkill kernel: sdc: Mode Sense: 00 5a 00 00
Jun  7 22:04:08 sigkill kernel: sdc: cache data unavailable
Jun  7 22:04:08 sigkill kernel: sdc: assuming drive cache: write through
Jun  7 22:04:08 sigkill kernel: SCSI device sdc: 586114704 512-byte hdwr sectors (300091 MB)
Jun  7 22:04:08 sigkill kernel: sdc: Write Protect is off
Jun  7 22:04:08 sigkill kernel: sdc: Mode Sense: 00 5a 00 00
Jun  7 22:04:08 sigkill kernel: sdc: cache data unavailable
Jun  7 22:04:08 sigkill kernel: sdc: assuming drive cache: write through
Jun  7 22:04:08 sigkill kernel:  sdc: sdc1 sdc2
Jun  7 22:04:08 sigkill kernel: sd 5:0:1:0: Attached scsi disk sdc
Jun  7 22:04:08 sigkill kernel: sd 5:0:1:0: Attached scsi generic sg2 type 0
Jun  7 22:04:33 sigkill kernel: ReiserFS: sdc2: found reiserfs format "3.6" with standard journal
Jun  7 22:04:48 sigkill kernel: ReiserFS: sdc2: using ordered data mode
Jun  7 22:04:48 sigkill kernel: reiserfs: using flush barriers
Jun  7 22:04:48 sigkill kernel: ReiserFS: sdc2: journal params: device sdc2, size 8192, journal first block 18, max trans len 1024, max batch 900, max commit age 30, max trans age 30
Jun  7 22:04:48 sigkill kernel: ReiserFS: sdc2: checking transaction log (sdc2)
Jun  7 22:04:48 sigkill kernel: ReiserFS: sdc2: Using r5 hash to sort names

The disk works as expected. Waiting then some time until the disk goes to power
save mode (nothing in the logs about this but the disk is telling this).

Trying to access the mounted file system again leads to:

Jun  8 00:18:08 sigkill kernel: sd 5:0:1:0: Device not ready.
Jun  8 00:18:08 sigkill kernel: end_request: I/O error, dev sdc, sector 608948
Jun  8 00:18:08 sigkill kernel: Buffer I/O error on device sdc2, logical block 3826
Jun  8 00:18:08 sigkill kernel: lost page write due to I/O error on sdc2
Jun  8 00:18:08 sigkill kernel: Buffer I/O error on device sdc2, logical block 3827
Jun  8 00:18:08 sigkill kernel: lost page write due to I/O error on sdc2
Jun  8 00:18:08 sigkill kernel: sd 5:0:1:0: Device not ready.
Jun  8 00:18:08 sigkill kernel: end_request: I/O error, dev sdc, sector 608964
Jun  8 00:18:08 sigkill kernel: REISERFS: abort (device sdc2): Journal write error in flush_commit_list
Jun  8 00:18:08 sigkill kernel: REISERFS: Aborting journal for filesystem on sdc2
Jun  8 00:18:16 sigkill kernel: sd 5:0:1:0: Device not ready.
Jun  8 00:18:16 sigkill kernel: end_request: I/O error, dev sdc, sector 563880524
Jun  8 00:18:16 sigkill kernel: ReiserFS: sdc2: warning: vs-13070: reiserfs_read_locked_inode: i/o failure occurred trying to find stat data of [176217 195377 0x0 SD]
Jun  8 00:18:16 sigkill kernel: sd 5:0:1:0: Device not ready.
Jun  8 00:18:16 sigkill kernel: end_request: I/O error, dev sdc, sector 563880524
Jun  8 00:18:16 sigkill kernel: ReiserFS: sdc2: warning: vs-13070: reiserfs_read_locked_inode: i/o failure occurred trying to find stat data of [176217 176417 0x0 SD]
Jun  8 00:18:41 sigkill kernel: sd 5:0:1:0: Device not ready.
Jun  8 00:18:41 sigkill kernel: end_request: I/O error, dev sdc, sector 608972
Jun  8 00:18:41 sigkill kernel: Buffer I/O error on device sdc2, logical block 3829
Jun  8 00:18:41 sigkill kernel: lost page write due to I/O error on sdc2
Jun  8 00:18:41 sigkill kernel: Buffer I/O error on device sdc2, logical block 3830
Jun  8 00:18:41 sigkill kernel: lost page write due to I/O error on sdc2
Jun  8 00:18:41 sigkill kernel: sd 5:0:1:0: Device not ready.
Jun  8 00:18:41 sigkill kernel: end_request: I/O error, dev sdc, sector 608988

The system does recover from this situation if you disconnect and reconnect the
drive.






