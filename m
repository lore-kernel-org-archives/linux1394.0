Subject: Re: Another must-fix: sbp2 and firewire hard disk crashes hard.
From: Torrey Hoffman <thoffman@arnor.net>
In-Reply-To: <20030605175412.GF625@phunnypharm.org>
References: <1054770509.1198.79.camel@torrey.et.myrio.com>
	 <3EDE870C.1EFA566C@digeo.com>
	 <1054838369.1737.11.camel@torrey.et.myrio.com>
	 <20030605175412.GF625@phunnypharm.org>
Message-Id: <1054858724.3519.19.camel@torrey.et.myrio.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun  5 17:20:03 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Andrew Morton <akpm@digeo.com>, linux firewire devel <linux1394-devel@lists.sourceforge.net>

More on the ongoing SBP2 saga.

I've recompiled 2.5.70-bk9 with the same config except I turned off slab
debugging and IO debugging.  It seemed better at first... The "node
added" messages showed up this time, for instance.

I booted with the IDE-to-FW enclosure containing the small Fujitsu drive
plugged in, and didn't get any crash or kernel errors during at
startup.  I was able to fdisk the drive and run mkreiserfs.

So then I plugged in and turned on the IDE-to-FW enclosure with the
Western Digital drive, and the kernel noticed it right away, without me
even running the "rescan-firewire" script.

/proc/partitions was automatically updated with the partitions on both
sda and sdb.  Looks good!  I was able to mount all the partitions, but
when I tried to copy some files from one drive (a vfat partition) to the
other (the new reiserfs partition) the copy hung for a while with IO
errors. In a different terminal, running "ls" on the vfat partition
produced IO errors as well.   Ctrl-C and killing the cp from another
terminal seemed to have no effect.  But while I was writing this email,
it eventually exited.

It seems like the error recovery isn't as good as it should be.  I could
hear the drive spinning down and spinning up repeatedly.  Not good :-(

Here's some of the resulting kernel log 
(my dmesg ringbuffer is just full of "Jun  5 17:05:22 torrey kernel:
FAT: bread(block 90082) in fat_access failed" messages now)


ieee1394: unsolicited response packet received - np
ieee1394: contents: ffc27960 ffc00000 00000000 00000000
ieee1394: unsolicited response packet received - np
ieee1394: contents: ffc27d60 ffc00000 00000000 00000000
ieee1394: ConfigROM quadlet transaction error for node 01:1023
ieee1394: Node 00:1023 changed to 02:1023
ieee1394: Device removed: ID:BUS[00:1023]  GUID[0004830000002cb3]
ieee1394: sbp2: Logged out of SBP-2 device
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node[00:1023]: Max speed [S400] - Max payload [2048]
  Vendor: FUJITSU   Model: MPE3043AE         Rev:     
  Type:   Direct-Access                      ANSI SCSI revision: 06
SCSI device sda: 8466255 512-byte hdwr sectors (4335 MB)
sda: asking for cache data failed
sda: assuming drive cache: write through
 sda: sda1
Attached scsi disk sda at scsi0, channel 0, id 0, lun 0
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0004830000002cb3]
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node[01:1023]: Max speed [S400] - Max payload [2048]
  Vendor: WDC WD12  Model: 00JB-75CRA0       Rev:     
  Type:   Direct-Access                      ANSI SCSI revision: 06
SCSI device sdb: 234375000 512-byte hdwr sectors (120000 MB)
sdb: asking for cache data failed
sdb: assuming drive cache: write through
 sdb: sdb1 sdb2
Attached scsi disk sdb at scsi0, channel 0, id 1, lun 0
ieee1394: Node added: ID:BUS[0-01:1023]  GUID[0050c501e005014b]
agpgart: Found an AGP 2.0 compliant device at 00:00.0.
agpgart: Putting AGP V2 device at 00:00.0 into 1x mode
agpgart: Putting AGP V2 device at 01:00.0 into 1x mode
PCI: Found IRQ 10 for device 02:01.0
PCI: Sharing IRQ 10 with 02:0b.0
found reiserfs format "3.6" with standard journal
Reiserfs journal params: device sda1, size 8192, journal first block 18, max trans len 1024, max batch 900, max commit age 30, max trans age 30
reiserfs: checking transaction log (sda1) for (sda1)
Using r5 hash to sort names
ieee1394: sbp2: aborting sbp2 command
0x28 00 00 00 fb ec 00 00 01 00 
ieee1394: sbp2: aborting sbp2 command
0x00 00 00 00 00 00 
ieee1394: sbp2: reset requested
ieee1394: sbp2: Generating sbp2 fetch agent reset
ieee1394: sbp2: aborting sbp2 command
0x00 00 00 00 00 00 
ieee1394: sbp2: reset requested
ieee1394: sbp2: Generating sbp2 fetch agent reset
ieee1394: sbp2: aborting sbp2 command
0x00 00 00 00 00 00 
ieee1394: sbp2: reset requested
scsi: Device offlined - not ready after error recovery: host 0 channel 0
id 1 lun 0
SCSI error : <0 0 1 0> return code = 0x6050000
end_request: I/O error, dev sdb, sector 64492
FAT: bread(block 64429) in fat_access failed
FAT: bread(block 63618) in fat_access failed
FAT: bread(block 63799) in fat_access failed
FAT: bread(block 63928) in fat_access failed
FAT: bread(block 64009) in fat_access failed
FAT: bread(block 64053) in fat_access failed
FAT: bread(block 64175) in fat_access failed
FAT: bread(block 64227) in fat_access failed
FAT: bread(block 64249) in fat_access failed
FAT: bread(block 64375) in fat_access failed
FAT: bread(block 64375) in fat_access failed
FAT: bread(block 64429) in fat_access failed
FAT: bread(block 64594) in fat_access failed
FAT: bread(block 64697) in fat_access failed
FAT: bread(block 64950) in fat_access failed
...

(etc)

I'm going to try my 250 GB drive with this kernel now.

-- 
Torrey Hoffman <thoffman@arnor.net>




