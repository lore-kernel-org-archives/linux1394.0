From: Ben Collins <bcollins@debian.org>
Subject: Re: Fw: [Bugme-new] [Bug 2493] New: hard freeze on heavy load with external firewire hard drive
Message-ID: <20040420115256.GI3647@phunnypharm.org>
References: <20040411122134.30858beb.akpm@osdl.org> <20040411191637.GT1947@phunnypharm.org> <20040411124250.3cc344dd.akpm@osdl.org> <1082462899.5969.16.camel@localhost>
Mime-Version: 1.0
In-Reply-To: <1082462899.5969.16.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 20 05:23:11 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Thomas Charbonnel <thomas@undata.org>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net

> I've been running 2.6.5-mm4 for one week now and could not reproduce the
> problem. This being said I still have the problem of the device
> spontaneously changing node while mounted :
> ieee1394: Node changed: 0-01:1023 -> 0-00:1023
> ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[0010b92000c66716]
> which results in this :
> scsi0 (1:0): rejecting I/O to dead device
> and eventually this :
> Buffer I/O error on device sda2, logical block 108
> lost page write due to I/O error on sda2
> journal-601, buffer write failed

The only way it would do that is if there was a bus reset. Maybe your
cable is loose?

When this happens, did the sbp2 driver try to reconnect to the drive?
Did it succeed? Did it change the drive letter? What is it that is
causing the sys_umount() below?

Also, I can't account for filesystems or the VFS not being able to
handle a device being removed during write. I've never been able to
figure out how to get them to gracefully handle that situation.

>  [<c01c2ee9>] flush_commit_list+0x2d9/0x450
>  [<c01c7b9e>] do_journal_end+0x73e/0xbe0
>  [<c01c3f5c>] do_journal_release+0x8c/0x100
>  [<c01c651d>] journal_mark_dirty+0x10d/0x2a0
>  [<c0160b63>] wake_up_buffer+0x13/0x50
>  [<c0160bcd>] unlock_buffer+0x2d/0x50
>  [<c01c3fed>] journal_release+0x1d/0x30
>  [<c01b3b35>] reiserfs_put_super+0x25/0x160
>  [<c01667d7>] generic_shutdown_super+0x227/0x250
>  [<c016770d>] kill_block_super+0x1d/0x40
>  [<c01663aa>] deactivate_super+0x8a/0x120
>  [<c017fcbf>] sys_umount+0x3f/0x90
>  [<c015e9d9>] filp_close+0x59/0x90
>  [<c015ea7d>] sys_close+0x6d/0xb0
>  [<c017fd25>] sys_oldumount+0x15/0x20
>  [<c010437b>] syscall_call+0x7/0xb
>  
> Code: 24 04 8b 44 24 18 89 5c 24 0c 8b 5c 24 14 89 04 24 e8 01 fe ff ff
> c7 04 24 9d 26 50 c0 b9 e0 e9 65 c0 89 4c 24 04 e8 cc a2 f6 ff <0f> 0b
> 52 01 2f 6d 50 c0 c7 04 24 e0 e0 50 c0 b8 c2 69 50 c0 8d
> 
> Also hotpluging the device gives this :
> ieee1394: Error parsing configrom for node 0-01:1023
> ieee1394: The root node is not cycle master capable; selecting a new
> root node and resetting...
> ieee1394: Error parsing configrom for node 0-00:1023
> ieee1394: Node changed: 0-00:1023 -> 0-01:1023
> ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0010b92000c66716]
> scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices
> ieee1394: sbp2: Logged into SBP-2 device
> ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
>   Vendor: Maxtor    Model: 5000DV            Rev: 0100
>   Type:   Direct-Access                      ANSI SCSI revision: 06
> SCSI device sda: 320171008 512-byte hdwr sectors (163928 MB)
> sda: asking for cache data failed
> sda: assuming drive cache: write through
>  /dev/scsi/host0/bus0/target1/lun0: p1 p2 p3
> Attached scsi disk sda at scsi0, channel 0, id 1, lun 0
> Attached scsi generic sg0 at scsi0, channel 0, id 1, lun 0,  type 0
> 
> However the configrom error parsing and resulting node changing does not
> happen if I boot with the device already powered and plugged.

How about showing me the output when this happens instead? What is
visible in /sys/bus/ieee1394/devices/ after loading the driver in the
situation where the device is already connected? Does the same thing
happen when you unload the driver and reload it again (with the device
still connected)?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



