Subject: Re: [RFC] Broken SBP-2 devices
References: <m33bhll3k9.fsf_-_@localhost.localdomain>
	<m3hd5y8q13.fsf@localhost.localdomain>
From: Mathieu Chouquet-Stringer <ml2news@free.fr>
In-Reply-To: <m3hd5y8q13.fsf@localhost.localdomain>
Message-ID: <m3mzfq6lh6.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 16 15:04:05 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathieu Chouquet-Stringer <ml2news@free.fr>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

ml2news@free.fr (Mathieu Chouquet-Stringer) writes:
> The sparc should do just fine, it has a firewire pci card...

Alright so 2.6.12 works (well sort of):

eth1394: $Rev: 1247 $ Ben Collins <bcollins@debian.org>
sbp2: $Rev: 1219 $ Ben Collins <bcollins@debian.org>
scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices
eth1394: eth1: IEEE-1394 IPv4 over 1394 Ethernet (fw-host0)
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
  Vendor: Apple     Model: iPod              Rev: 1.62
  Type:   Direct-Access                      ANSI SCSI revision: 02
sda: Spinning up disk......ready
SCSI device sda: 117210240 512-byte hdwr sectors (60012 MB)
sda: Write Protect is off
sda: Mode Sense: 04 00 00 00
SCSI device sda: drive cache: write through
SCSI device sda: 117210240 512-byte hdwr sectors (60012 MB)
sda: Write Protect is off
sda: Mode Sense: 04 00 00 00
SCSI device sda: drive cache: write through
 sda: sda1 sda2
Attached scsi removable disk sda at scsi0, channel 0, id 0, lun 0
end_request: I/O error, dev sda, sector 117210229
Buffer I/O error on device sda2, logical block 117129904
Buffer I/O error on device sda2, logical block 117129905
Buffer I/O error on device sda2, logical block 117129906
Buffer I/O error on device sda2, logical block 117129907
Buffer I/O error on device sda2, logical block 117129908
Buffer I/O error on device sda2, logical block 117129909
Buffer I/O error on device sda2, logical block 117129910
Buffer I/O error on device sda2, logical block 117129911
Buffer I/O error on device sda2, logical block 117129912
Buffer I/O error on device sda2, logical block 117129913
end_request: I/O error, dev sda, sector 117210229
end_request: I/O error, dev sda, sector 117210229
end_request: I/O error, dev sda, sector 117210229
end_request: I/O error, dev sda, sector 117210229
end_request: I/O error, dev sda, sector 117210229
end_request: I/O error, dev sda, sector 117210229


I can trigger plenty of these IO errors but the ipod doesn't die.



While with 2.6.16-rc6-g74c00241:


ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[000a270002aaadad]
ieee1394: Host added: ID:BUS[0-01:1023]  GUID[005042d10230e76e]
ieee1394: sbp2: Driver forced to serialize I/O (serialize_io=1)
ieee1394: sbp2: Try serialize_io=0 for better performance
scsi1 : SBP-2 IEEE-1394
eth1394: eth1: IEEE-1394 IPv4 over 1394 Ethernet (fw-host0)
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
  Vendor: Apple     Model: iPod              Rev: 1.62
  Type:   Direct-Access-RBC                  ANSI SCSI revision: 00
sda: Spinning up disk.......ready
SCSI device sda: 117210240 512-byte hdwr sectors (60012 MB)
sda: Write Protect is off
sda: Mode Sense: 00 08 00 00
SCSI device sda: drive cache: write through
SCSI device sda: 117210240 512-byte hdwr sectors (60012 MB)
sda: Write Protect is off
sda: Mode Sense: 00 08 00 00
SCSI device sda: drive cache: write through
 sda: sda1 sda2
sd 1:0:0:0: Attached scsi removable disk sda
end_request: I/O error, dev sda, sector 117210229
Buffer I/O error on device sda2, logical block 117129904
Buffer I/O error on device sda2, logical block 117129905
Buffer I/O error on device sda2, logical block 117129906
Buffer I/O error on device sda2, logical block 117129907
Buffer I/O error on device sda2, logical block 117129908
Buffer I/O error on device sda2, logical block 117129909
Buffer I/O error on device sda2, logical block 117129910
Buffer I/O error on device sda2, logical block 117129911
Buffer I/O error on device sda2, logical block 117129912
Buffer I/O error on device sda2, logical block 117129913
end_request: I/O error, dev sda, sector 117210229
end_request: I/O error, dev sda, sector 117210229
end_request: I/O error, dev sda, sector 117210229
end_request: I/O error, dev sda, sector 117210229
end_request: I/O error, dev sda, sector 117210229
end_request: I/O error, dev sda, sector 117210229
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80341
end_request: I/O error, dev sda, sector 80469
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325
end_request: I/O error, dev sda, sector 80325

At this point the disk is dead:
dd if=/dev/sda of=/dev/null
dd: reading `/dev/sda': Input/output error
0+0 records in
0+0 records out
0 bytes (0 B) copied, 0.398441 seconds, 0.0 kB/s

end_request: I/O error, dev sda, sector 0
printk: 723 messages suppressed.
Buffer I/O error on device sda, logical block 0
end_request: I/O error, dev sda, sector 16
Buffer I/O error on device sda, logical block 1
Buffer I/O error on device sda, logical block 2
Buffer I/O error on device sda, logical block 3

So I guess the fix_capacity trick is not really the answer (even if it
alleviates the problem) as the sizes reported by 2.6.12 and
2.6.16-rc6-g74c00241 are the same... Note the "Mode Sense" differ too.

-- 
Mathieu Chouquet-Stringer



