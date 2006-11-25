Message-ID: <4568C3A5.70002@fbihome.de>
Date: Sat, 25 Nov 2006 23:28:53 +0100
From: Joern Quillman <quillman@fbihome.de>
MIME-Version: 1.0
Subject: Re: sbp2 login timeout + BUG in nodemgr/ sysfs_create_file (was Re:
	Spinup of SCSI Disks: allow_restart won't work on 2.6.18)
References: <455DF39A.6090209@fbihome.de> <455E2D44.5030903@gmx.de>
	<455E4703.3080005@s5r6.in-berlin.de> <456188FD.3020108@fbihome.de>
	<45619611.5020502@s5r6.in-berlin.de> <45622CF5.507@fbihome.de>
	<45624009.3040208@s5r6.in-berlin.de>
	<456392C6.901@s5r6.in-berlin.de>
In-Reply-To: <456392C6.901@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-15; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

I finally had some time to test your patch. See below

Stefan Richter wrote:
> (Joern, I'd like to move this discussion to linux1394-devel. You don't
> have to subscribe to post.)
>
> [...]
>   
>> This should not be a problem per se, although it won't be possible to
>> actually use the disk after a login failure of course.
>>     
> [...]
>
> What we can see from the log is:
>
> [...]
>   
> This is an astonishing oversight, considering that this problem has
> always been in the code. I'm sure many people with multiple SBP-2
> devices came across this and cursed over the fragile drivers... (I have
> a number of SBP-2 devices myself and occasionally use a few of them
> together, but I very rarely switch on two or more at once.)
>
> I will think about how to correct this.
>
>
> However, the following BUG is another, unrelated or weakly related problem:
>   
> [...]
> No, it doesn't seem to have to do with the contents of the sysfs
> attribute that was attempted to be created. It rather looks like the
> kernel object for which the attribute was to be added did not exist
> (anymore). But I'm not sure about this, and right now I don't see how
> this can happen.
>
> Joern, one thing you could do if you have the time is to try to
> reproduce this
>  - under Linux 2.6.18,
>  - under Linux 2.6.19-rcX plus ieee1394 updates from
>    http://me.in-berlin.de/~s5r6/linux1394/updates/.
> (I will upload a new version for -rc6 within the hour, although the last
> -rc5 patch should work too.) I'm afraid though that even the latest code
> will feature this bug, wherever it comes from. It could also be a bug in
> sysfs or driver core though.
>   

I installed your patch and did the following test:
Booting up, login in and then turning on the external enclosure with the 
three bridges and disks.
After detecting /dev/sda it got stuck for about 15 seconds and then 
continued to detect the remaining two disks sdb and sdc
But!!
I also bootet up 2.6.17 Debian Kernel and it had the same behaviour.
2.6.19-rc6 without your patch still throws a BUG message.
The 3 different logs are attached in the order
2.6.17-Debian
2.6.19-rc6 without patch
2.6.19-rc6 with your latest patch

Hope this helps
I will try to reproduce/test it under 2.6.18 at this weekend, too.
Joern


2.6.17 Debian
------------------------------------------------------------------
ieee1394: The root node is not cycle master capable; selecting a new 
root node and resetting...
ieee1394: Error parsing configrom for node 0-00:1023
ieee1394: Error parsing configrom for node 0-01:1023
ieee1394: Error parsing configrom for node 0-02:1023
ieee1394: Node changed: 0-00:1023 -> 0-03:1023
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0001d20000091ab2]
ieee1394: Node added: ID:BUS[0-01:1023]  GUID[0001d20000093c4d]
ieee1394: Error parsing configrom for node 0-02:1023
scsi0 : SBP-2 IEEE-1394
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [1024]
  Vendor: Maxtor 4  Model: D080H4            Rev: DAK0
  Type:   Direct-Access-RBC                  ANSI SCSI revision: 04
scsi1 : SBP-2 IEEE-1394
SCSI device sda: 160086528 512-byte hdwr sectors (81964 MB)
sda: Write Protect is off
sda: Mode Sense: 11 00 00 00
SCSI device sda: drive cache: write back
SCSI device sda: 160086528 512-byte hdwr sectors (81964 MB)
sda: Write Protect is off
sda: Mode Sense: 11 00 00 00
SCSI device sda: drive cache: write back
 sda: sda1
sd 0:0:0:0: Attached scsi disk sda
ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
sbp2: probe of 0001d20000093c4d-0 failed with error -16
ieee1394: Node added: ID:BUS[0-02:1023]  GUID[0001d2000003e934]
ieee1394: sbp2: Error reconnecting to SBP-2 device - reconnect failed
ieee1394: sbp2: Logged out of SBP-2 device
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [1024]
scsi2 : SBP-2 IEEE-1394
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-02:1023: Max speed [S400] - Max payload [1024]
  Vendor: Maxtor 9  Model: 8196H8            Rev: ZAH8
  Type:   Direct-Access-RBC                  ANSI SCSI revision: 04
SCSI device sdb: 160086528 512-byte hdwr sectors (81964 MB)
sdb: Write Protect is off
sdb: Mode Sense: 11 00 00 00
SCSI device sdb: drive cache: write back
SCSI device sdb: 160086528 512-byte hdwr sectors (81964 MB)
sdb: Write Protect is off
sdb: Mode Sense: 11 00 00 00
SCSI device sdb: drive cache: write back
 sdb: sdb1
sd 2:0:0:0: Attached scsi disk sdb
scsi3 : SBP-2 IEEE-1394
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-01:1023: Max speed [S400] - Max payload [1024]
  Vendor: Maxtor 4  Model: D080H4            Rev: DAH0
  Type:   Direct-Access-RBC                  ANSI SCSI revision: 04
SCSI device sdc: 160086528 512-byte hdwr sectors (81964 MB)
sdc: Write Protect is off
sdc: Mode Sense: 11 00 00 00
SCSI device sdc: drive cache: write back
SCSI device sdc: 160086528 512-byte hdwr sectors (81964 MB)
sdc: Write Protect is off
sdc: Mode Sense: 11 00 00 00
SCSI device sdc: drive cache: write back
 sdc: sdc1
sd 3:0:0:0: Attached scsi disk sdc
--------------------------------------------------------------------


2.6.19-rc6 without patch
----------------------------------------------------------------------
ieee1394: The root node is not cycle master capable; selecting a new 
root node and resetting...
ieee1394: Error parsing configrom for node 0-00:1023
ieee1394: Error parsing configrom for node 0-01:1023
ieee1394: Error parsing configrom for node 0-02:1023
ieee1394: Node changed: 0-00:1023 -> 0-03:1023
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0001d20000091ab2]
ieee1394: Node added: ID:BUS[0-01:1023]  GUID[0001d20000093c4d]
ieee1394: Error parsing configrom for node 0-02:1023
scsi0 : SBP-2 IEEE-1394
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [1024]
scsi 0:0:0:0: Direct-Access-RBC Maxtor 4 D080H4           DAK0 PQ: 0 ANSI: 4
scsi1 : SBP-2 IEEE-1394
SCSI device sda: 160086528 512-byte hdwr sectors (81964 MB)
sda: Write Protect is off
sda: Mode Sense: 11 00 00 00
SCSI device sda: drive cache: write back
SCSI device sda: 160086528 512-byte hdwr sectors (81964 MB)
sda: Write Protect is off
sda: Mode Sense: 11 00 00 00
SCSI device sda: drive cache: write back
 sda: sda1
sd 0:0:0:0: Attached scsi disk sda
ieee1394: sbp2: Error logging into SBP-2 device - timed out
sbp2: probe of 0001d20000093c4d-0 failed with error -16
------------[ cut here ]------------
kernel BUG at fs/sysfs/file.c:460!
invalid opcode: 0000 [#1]
SMP
Modules linked in: sd_mod nfs nfsd exportfs lockd nfs_acl sunrpc button 
ac battery ipv6 dm_snapshot dm_mirror dm_mod sr_mod sbp2 scsi_mod 
xirc2ps_cs joydev pcmcia firmware_class tsdev i2c_piix4 yenta_socket 
i810_audio ac97_codec psmouse i2c_core rtc rsrc_nonstatic pcmcia_core 
serio_raw evdev floppy snd_intel8x0 snd_ac97_codec snd_ac97_bus snd_pcm 
snd_timer snd soundcore snd_page_alloc parport_pc parport pcspkr ext3 
jbd mbcache ide_generic ide_cd cdrom ide_disk piix generic ide_core 
uhci_hcd usbcore ohci1394 ieee1394 thermal processor fan
CPU:    0
EIP:    0060:[<c01966c6>]    Not tainted VLI
EFLAGS: 00010202   (2.6.19-rc6 #1)
EIP is at sysfs_create_file+0x19/0x31
eax: c82ac400   ebx: cc85f12c   ecx: c82ac4b0   edx: cc85f101
esi: cc85f12c   edi: 00000000   ebp: c82ac400   esp: cb03deb8
ds: 007b   es: 007b   ss: 0068
Process knodemgrd_0 (pid: 545, ti=cb03c000 task=cb56c030 task.ti=cb03c000)
Stack: c82ac438 c021ed64 c82ac438 00000001 c82ac594 cc84f029 c82ac614 
00000014
       cc853f32 c9c794f4 00000000 c9c79400 fffffffc c82ac400 ccc3a000 
00000000
       00000000 cc84f45c fffffffc ccbb2058 c9c79400 cb65d3b8 00000000 
01bb2058
Call Trace:
 [<c021ed64>] device_create_file+0x1c/0x2b
 [<cc84f029>] nodemgr_register_device+0xd0/0x150 [ieee1394]
 [<cc84f45c>] nodemgr_process_unit_directory+0x333/0x348 [ieee1394]
 [<cc84f668>] nodemgr_probe_ne+0x183/0x37a [ieee1394]
 [<cc850204>] nodemgr_host_thread+0x827/0x970 [ieee1394]
 [<cc84f9dd>] nodemgr_host_thread+0x0/0x970 [ieee1394]
 [<c01304d2>] kthread+0xc2/0xf0
 [<c0130410>] kthread+0x0/0xf0
 [<c01038bb>] kernel_thread_helper+0x7/0x10
 =======================
Code: 83 c0 74 e8 65 08 10 00 89 e8 83 c4 10 5b 5e 5f 5d c3 85 c0 89 c1 
53 89 d3 74 10 83 78 30 00 0f 94 c2 85 db 0f 94 c0 08 c2 74 08 <0f> 0b 
cc 01 d0 56 2b c0 8b 41 30 89 da b9 04 00 00 00 5b e9 5e
EIP: [<c01966c6>] sysfs_create_file+0x19/0x31 SS:ESP 0068:cb03deb8
 ------------------------------------------------------------------------------------


2.6.19-rc6 with your latest patch
-------------------------------------------------------------------------------------
ieee1394: The root node is not cycle master capable; selecting a new 
root node and resetting...
ieee1394: Error parsing configrom for node 0-00:1023
ieee1394: Error parsing configrom for node 0-01:1023
ieee1394: Error parsing configrom for node 0-02:1023
ieee1394: Node changed: 0-00:1023 -> 0-03:1023
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0001d20000091ab2]
ieee1394: Node added: ID:BUS[0-01:1023]  GUID[0001d20000093c4d]
ieee1394: Error parsing configrom for node 0-02:1023
scsi0 : SBP-2 IEEE-1394
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [1024]
  Vendor: Maxtor 4  Model: D080H4            Rev: DAK0
  Type:   Direct-Access-RBC                  ANSI SCSI revision: 04
scsi1 : SBP-2 IEEE-1394
SCSI device sda: 160086528 512-byte hdwr sectors (81964 MB)
sda: Write Protect is off
sda: Mode Sense: 11 00 00 00
SCSI device sda: drive cache: write back
SCSI device sda: 160086528 512-byte hdwr sectors (81964 MB)
sda: Write Protect is off
sda: Mode Sense: 11 00 00 00
SCSI device sda: drive cache: write back
 sda: sda1
sd 0:0:0:0: Attached scsi disk sda
ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
sbp2: probe of 0001d20000093c4d-0 failed with error -16
ieee1394: Node added: ID:BUS[0-02:1023]  GUID[0001d2000003e934]
ieee1394: sbp2: Error reconnecting to SBP-2 device - reconnect failed
ieee1394: sbp2: Logged out of SBP-2 device
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [1024]
scsi2 : SBP-2 IEEE-1394
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-02:1023: Max speed [S400] - Max payload [1024]
  Vendor: Maxtor 9  Model: 8196H8            Rev: ZAH8
  Type:   Direct-Access-RBC                  ANSI SCSI revision: 04
SCSI device sdb: 160086528 512-byte hdwr sectors (81964 MB)
sdb: Write Protect is off
sdb: Mode Sense: 11 00 00 00
SCSI device sdb: drive cache: write back
SCSI device sdb: 160086528 512-byte hdwr sectors (81964 MB)
sdb: Write Protect is off
sdb: Mode Sense: 11 00 00 00
SCSI device sdb: drive cache: write back
 sdb: sdb1
sd 2:0:0:0: Attached scsi disk sdb
scsi3 : SBP-2 IEEE-1394
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-01:1023: Max speed [S400] - Max payload [1024]
  Vendor: Maxtor 4  Model: D080H4            Rev: DAH0
  Type:   Direct-Access-RBC                  ANSI SCSI revision: 04
SCSI device sdc: 160086528 512-byte hdwr sectors (81964 MB)
sdc: Write Protect is off
sdc: Mode Sense: 11 00 00 00
SCSI device sdc: drive cache: write back
SCSI device sdc: 160086528 512-byte hdwr sectors (81964 MB)
sdc: Write Protect is off
sdc: Mode Sense: 11 00 00 00
SCSI device sdc: drive cache: write back
 sdc: sdc1
sd 3:0:0:0: Attached scsi disk sdc
-----------------------------------------------------------------------------------------



