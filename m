Subject: Re: 1394 ipod: transmit packet size 8 is too big
From: Tarmigan Casebolt <casebolt@stanford.edu>
In-Reply-To: <200403011948.i21Jm10f016161@einhorn.in-berlin.de>
References: <200403011948.i21Jm10f016161@einhorn.in-berlin.de>
Message-Id: <1078186424.2088.21.camel@tarm.stanford.edu>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  1 16:29:02 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi,

On Mon, 2004-03-01 at 11:50, Stefan Richter wrote:
> On 29 Feb, Tarmigan Casebolt wrote:
> > I get the following error when I plug in my ipod:
> >> ohci1394: fw-host0: Transmit packet size 8 is too big
> [...]
> > Chipset: Via VT6306
> > 
> > More relevant dmesg (after plugging in three times):
> >> ohci1394: $Rev: 1131 $ Ben Collins <bcollins@debian.org>
> >> ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[177]
> > MMIO=[fafff800-faffffff]  Max Packet=[2]
> 
> This has recently discussed:
> http://marc.theaimsgroup.com/?l=linux1394-devel&m=107765260503352&w=2
> 
> Please apply the attached patch and tell us how it works.
> If it works, post the additional line that is logged just after
> the above "greeting message" of the OHCI driver as well as all
> messages from the sbp2 driver. With your help we might be able to
> fix this permanently.
> 
> Apply the patch like this:
>   cd /usr/src/linux-2.6.4-rc1/drivers/ieee1394
>   patch -bp0 < ~/maxpacket.diff
> (The 'b' parameter just makes a copy of the file to be patched
> first.) Then recompile/ reinstall/ reload the 1394 drivers

Thanks, the patch worked and I can now mount the ipod as an hfsplus
partition as `mount -t hfsplus /dev/sdb /mnt/ipod`  Note this was not
sdb[1,2,3] that showed up in dmesg.  Anyway that part worked very well.

Trying to "eject" the ipod didn't work as well.  After umount  I did
`rmmod ohci1394` `rmmod sbp2` `rmmod ieee1394` `rmmod hfsplus` though I
probably should have done the hfsplus stuff first.  See the mess at the
end of dmesg.  The real reason I'm doing this is I actually would like
to test the hfsplus support in 2.6.4-rc1 more than the ieee1394
stuff;-)  

I'll continue to play around with it and hopefully figure out the
correct ejecting/rmmoding order.  I'd like to figure out if the
"Badness" at the end of dmesg is because of how I ejected, the ohci1394
stuff, or hfsplus stuff.  Please let me know what you think it might
be.  Also let me know what else I can do to help figure out the Via
stuff.  I'm not much of a kernel hacker, but I could recompile with
debugging on for ieee1394 if you wanted in the next few days.

Thanks,
Tarm


Here's the some of dmesg you asked for:

ohci1394: $Rev: 1131 $ Ben Collins <bcollins@debian.org>
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[177] 
MMIO=[fafff800-faffffff]  Max Packet=[2]
ohci1394: fw-host0: vendor 1106 device 3044 - enforcing Max
Packet=[2048]
ip_tables: (C) 2000-2002 Netfilter core team
ieee1394: Host added: ID:BUS[0-00:1023]  GUID[001106000000dbb9]
3c59x: Donald Becker and others. www.scyld.com/network/vortex.html
0000:02:04.0: 3Com PCI 3c905C Tornado at 0xdc80. Vers LK1.1.19
divert: allocating divert_blk for eth0
natsemi dp8381x driver, version 1.07+LK1.0.17, Sep 27, 2002
  originally by Donald Becker <becker@scyld.com>
  http://www.scyld.com/network/natsemi.html
  2.4.x kernel port by Jeff Garzik, Tjeerd Mulder
divert: allocating divert_blk for eth1
eth1: NatSemi DP8381[56] at 0xd09d2000, 00:02:e3:1e:13:a9, IRQ 177.
NET: Registered protocol family 10
Disabled Privacy Extensions on device c0365ce0(lo)
IPv6 over IPv4 tunneling driver
divert: not allocating divert_blk for non-ethernet device sit0
eth0: no IPv6 routers present
lp0: using parport0 (polling).
lp0: console ready
atkbd.c: Unknown key released (translated set 2, code 0x7a on
isa0060/serio0).
atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.
atkbd.c: Unknown key released (translated set 2, code 0x7a on
isa0060/serio0).
atkbd.c: This is an XFree86 bug. It shouldn't access hardware directly.
hdc: ATAPI 32X CD-ROM CD-R/RW drive, 4096kB Cache, UDMA(33)
Uniform CD-ROM driver Revision: 3.20
hdd: ATAPI 48X DVD-ROM drive, 512kB Cache, UDMA(33)
cdrom: This disc doesn't have any tracks I recognize!
cdrom: This disc doesn't have any tracks I recognize!
printk: 7 messages suppressed.
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[000a27000252574e]
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
sbp2: $Rev: 1144 $ Ben Collins <bcollins@debian.org>
scsi2 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]
  Vendor: Apple     Model: iPod              Rev: 1.50
  Type:   Direct-Access                      ANSI SCSI revision: 02
sdb: Spinning up disk....ready
SCSI device sdb: 19531260 512-byte hdwr sectors (10000 MB)
sdb: test WP failed, assume Write Enabled
sdb: asking for cache data failed
sdb: assuming drive cache: write through
 sdb: [mac] sdb1 sdb2 sdb3
Attached scsi removable disk sdb at scsi2, channel 0, id 0, lun 0
FAT: bogus number of reserved sectors
VFS: Can't find a valid FAT filesystem on dev sdb.
ieee1394: Node removed: ID:BUS[0-01:1023]  GUID[001106000000dbb9]
ieee1394: Node removed: ID:BUS[0-00:1023]  GUID[000a27000252574e]
ieee1394: sbp2: sbp2util_node_write_no_wait failed.
 
ieee1394: sbp2: Logged out of SBP-2 device
scsi2 (0:0): rejecting I/O to dead device
scsi2 (0:0): rejecting I/O to dead device
scsi2 (0:0): rejecting I/O to dead device
scsi2 (0:0): rejecting I/O to dead device
sdb : READ CAPACITY failed.
sdb : status=0, message=00, host=0, driver=04
sdb : sense not available.
scsi2 (0:0): rejecting I/O to dead device
sdb: Write Protect is off
sdb: Mode Sense: 00 00 00 00
scsi2 (0:0): rejecting I/O to dead device
sdb: asking for cache data failed
sdb: assuming drive cache: write through
scsi2 (0:0): rejecting I/O to dead device
SCSI error: host 2 id 0 lun 0 return code = 4000000
        Sense class 0, sense error 0, extended sense 0
scsi2 (0:0): rejecting I/O to dead device
scsi2 (0:0): rejecting I/O to dead device
scsi2 (0:0): rejecting I/O to dead device
scsi2 (0:0): rejecting I/O to dead device
sdb : READ CAPACITY failed.
sdb : status=0, message=00, host=0, driver=04
sdb : sense not available.
scsi2 (0:0): rejecting I/O to dead device
sdb: Write Protect is off
sdb: Mode Sense: 00 00 00 00
scsi2 (0:0): rejecting I/O to dead device
sdb: asking for cache data failed
sdb: assuming drive cache: write through
 sdb:<3>scsi2 (0:0): rejecting I/O to dead device
Buffer I/O error on device sdb, logical block 0
scsi2 (0:0): rejecting I/O to dead device
Buffer I/O error on device sdb, logical block 0
 unable to read partition table
scsi2 (0:0): rejecting I/O to dead device
scsi2 (0:0): rejecting I/O to dead device
scsi2 (0:0): rejecting I/O to dead device
scsi2 (0:0): rejecting I/O to dead device
scsi2 (0:0): rejecting I/O to dead device
SCSI error: host 2 id 0 lun 0 return code = 4000000
        Sense class 0, sense error 0, extended sense 0
Badness in kobject_get at lib/kobject.c:431
Call Trace:
 [<c01df4db>] kobject_get+0x4b/0x50
 [<d0860046>] scsi_disk_get+0x16/0x50 [sd_mod]
 [<d08605f0>] sd_open+0x40/0x130 [sd_mod]
 [<c017a4e3>] do_open+0x183/0x480
 [<c0171655>] get_empty_filp+0x35/0x100
 [<c01ce495>] file_alloc_security+0x35/0xa0
 [<c017a8a5>] blkdev_open+0x25/0x60
 [<c016f858>] dentry_open+0x128/0x1d0
 [<c016f722>] filp_open+0x52/0x60
 [<c016239e>] do_munmap+0x15e/0x1f0
 [<c016fc9d>] sys_open+0x4d/0x80
 [<c010c65d>] sysenter_past_esp+0x52/0x71
 
Unable to handle kernel paging request at virtual address 6b6b6e03
 printing eip:
d09e10fc
*pde = 00000000
Oops: 0000 [#1]
SMP
CPU:    1
EIP:    0060:[<d09e10fc>]    Not tainted
EFLAGS: 00010282
EIP is at scsi_device_get+0xc/0x80 [scsi_mod]
eax: 6b6b6b6b   ebx: 6b6b6b6b   ecx: c0350f18   edx: 00005500
esi: cc2b45f8   edi: cf9342b0   ebp: cb9abbc4   esp: cb369ee0
ds: 007b   es: 007b   ss: 0068
Process scsi_unique_id (pid: 3228, threadinfo=cb368000 task=ce5e31f0)
Stack: cc2b45f0 cc2b45f8 d0860068 cd396084 cc2b45f0 d08605f0 cf934258
cb368000
       cb9abbc4 cd396084 cf934258 cb368000 cb9abbc4 c017a4e3 c0171655
cfcd1ba8
       c4f1de68 cf934264 d0864280 00000000 c01ce495 00000002 cb9abbc4
c724abc8
Call Trace:
 [<d0860068>] scsi_disk_get+0x38/0x50 [sd_mod]
 [<d08605f0>] sd_open+0x40/0x130 [sd_mod]
 [<c017a4e3>] do_open+0x183/0x480
 [<c0171655>] get_empty_filp+0x35/0x100
 [<c01ce495>] file_alloc_security+0x35/0xa0
 [<c017a8a5>] blkdev_open+0x25/0x60
 [<c016f858>] dentry_open+0x128/0x1d0
 [<c016f722>] filp_open+0x52/0x60
 [<c016239e>] do_munmap+0x15e/0x1f0
 [<c016fc9d>] sys_open+0x4d/0x80
 [<c010c65d>] sysenter_past_esp+0x52/0x71
 
Code: 83 b8 98 02 00 00 03 74 5b 8d b0 8c 01 00 00 89 f0 e8 7e b0
 <3>Slab corruption: start=cc2b45f0, len=128
Redzone: 0x5a2cf071/0x5a2cf071.
Last user: [<c019ef60>](load_elf_interp+0x140/0x250)
020: 6c 6b 6b 6b 6b 6b 6b 6b 6b 6b 6b 6b 6b 6b 6b 6b
Prev obj: start=cc2b4564, len=128
Redzone: 0x170fc2a5/0x170fc2a5.
Last user: [<c024815f>](alloc_as_io_context+0xf/0x90)
000: 01 00 00 00 ad 4e ad de f0 80 24 c0 00 81 24 c0
010: 07 00 00 00 00 00 00 00 00 00 00 00 1d 00 02 00
Next obj: start=cc2b467c, len=128
Redzone: 0x170fc2a5/0x170fc2a5.
Last user: [<c0154988>](cache_grow+0x348/0x3a0)
000: 50 fa db ca 04 f1 db ca 00 00 00 00 00 60 b0 c6
010: 01 00 00 00 ff ff ff ff fe ff ff ff 5a 5a 5a 5a






