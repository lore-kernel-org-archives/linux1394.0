Message-ID: <456392C6.901@s5r6.in-berlin.de>
Date: Wed, 22 Nov 2006 00:59:02 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: sbp2 login timeout + BUG in nodemgr/ sysfs_create_file (was Re: Spinup
	of SCSI Disks: allow_restart won't work on 2.6.18)
References: <455DF39A.6090209@fbihome.de> <455E2D44.5030903@gmx.de>
	<455E4703.3080005@s5r6.in-berlin.de> <456188FD.3020108@fbihome.de>
	<45619611.5020502@s5r6.in-berlin.de> <45622CF5.507@fbihome.de>
	<45624009.3040208@s5r6.in-berlin.de>
In-Reply-To: <45624009.3040208@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Joern Quillman <quillman@fbihome.de>
Cc: linux1394-devel@lists.sourceforge.net

(Joern, I'd like to move this discussion to linux1394-devel. You don't
have to subscribe to post.)

On 2006-11-21 I wrote to linux-scsi:
> Joern Quillman wrote:
>> A new problem just arised:
>> When I switch on the external enclosure with 3 bridges and 3 disks a few
>> seconds "before" I plug the firewire connector into the PC everything
>> works.
>> But when I first plug in the connector and turn on the external
>> enclosure later, 2.6.19-rc6 hangs on the first disk and throws a BUG
>> message.
>> I have to reboot the PC then and I reproduced it serveral times.
>>
>> ------------------snip----------------------------------
>> ieee1394: Error parsing configrom for node 0-00:1023
>> ieee1394: Error parsing configrom for node 0-01:1023
>> ieee1394: Error parsing configrom for node 0-02:1023
>> ieee1394: Node changed: 0-00:1023 -> 0-03:1023
>> ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0001d20000091ab2]
>> ieee1394: Node added: ID:BUS[0-01:1023]  GUID[0001d20000093c4d]
>> ieee1394: Error parsing configrom for node 0-02:1023
>> scsi0 : SBP-2 IEEE-1394
>> ieee1394: sbp2: Logged into SBP-2 device
>> ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [1024]
>> scsi 0:0:0:0: Direct-Access-RBC Maxtor 4 D080H4           DAK0 PQ: 0
>> ANSI: 4
>> scsi1 : SBP-2 IEEE-1394
>> SCSI device sda: 160086528 512-byte hdwr sectors (81964 MB)
>> sda: Write Protect is off
>> sda: Mode Sense: 11 00 00 00
>> SCSI device sda: drive cache: write back
>> SCSI device sda: 160086528 512-byte hdwr sectors (81964 MB)
>> sda: Write Protect is off
>> sda: Mode Sense: 11 00 00 00
>> SCSI device sda: drive cache: write back
>> sda: sda1
>> sd 0:0:0:0: Attached scsi disk sda
>> ieee1394: sbp2: Error logging into SBP-2 device - timed out
>> sbp2: probe of 0001d20000093c4d-0 failed with error -16
> 
> This should not be a problem per se, although it won't be possible to
> actually use the disk after a login failure of course.
[...]

What we can see from the log is:

 - The host is node 3, the disks are nodes 2...0. When the "Node
changed" message appeared, these IDs (the PHY IDs) are known but the
configuration ROMs of the disks are not yet made available by the
bridges. Usually the bridges offer a proper ROM only after they were
able to scan the attached IDE device. Hence the first three log lines.
The ROM of the local host can of course be parsed and the node's
identity be established, hence the line "Node changed...".

 - Eventually, two of the disks make their ROM available and announce
this via bus resets. This happens in so close succession that it is
handled like a single bus reset by ieee1394's nodemgr. He successfully
scans the ROM of the nodes 0, and 1 (and of the previously present local
node 3) but still can't get the ROM of node 2 yet. He initiates
attachment of protocol drivers (here: of sbp2, which includes sbp2's
login procedure and the SCSI stack's inquiry). This comparably lengthy
procedure succeeds on node 0 but fails during the login attempt for node 1.

The reason for the login failure is not 100% clear, but the fact that
the third bridge took longer to ready its ROM than the other bridges
suggests that node 2 became ready and issued a bus reset while the
driver probe of node 1 went on. From what I remember of our code and
what I saw when I skimmed through it again right now, such a reset in
the middle of a login attempt is not handled at all.

This is an astonishing oversight, considering that this problem has
always been in the code. I'm sure many people with multiple SBP-2
devices came across this and cursed over the fragile drivers... (I have
a number of SBP-2 devices myself and occasionally use a few of them
together, but I very rarely switch on two or more at once.)

I will think about how to correct this.


However, the following BUG is another, unrelated or weakly related problem:

>> ------------[ cut here ]------------
>> kernel BUG at fs/sysfs/file.c:460!
>> invalid opcode: 0000 [#1]
>> SMP
>> Modules linked in: sd_mod nfs nfsd exportfs lockd nfs_acl sunrpc button
>> ac battery ipv6 de4x5 dm_snapshot dm_mirror dm_mod sr_mod sbp2 scsi_mod
>> ehci_hcd ohci_hcd tulip joydev tsdev pcmcia firmware_class evdev
>> i810_audio ac97_codec psmouse serio_raw floppy snd_intel8x0 yenta_socket
>> snd_ac97_codec snd_ac97_bus rsrc_nonstatic pcmcia_core snd_pcm snd_timer
>> snd soundcore snd_page_alloc parport_pc parport i2c_piix4 pcspkr
>> i2c_core rtc ext3 jbd mbcache ide_generic ide_cd cdrom ide_disk uhci_hcd
>> piix generic ide_core usbcore ohci1394 ieee1394 thermal processor fan
>> CPU:    0
>> EIP:    0060:[<c01966c6>]    Not tainted VLI
>> EFLAGS: 00010202   (2.6.19-rc6 #1)
>> EIP is at sysfs_create_file+0x19/0x31
>> eax: c7d03800   ebx: cc85f12c   ecx: c7d038b0   edx: cc85f101
>> esi: cc85f12c   edi: 00000000   ebp: c7d03800   esp: cb5f1eb8
>> ds: 007b   es: 007b   ss: 0068
>> Process knodemgrd_0 (pid: 549, ti=cb5f0000 task=cb595ab0 task.ti=cb5f0000)
>> Stack: c7d03838 c021ed64 c7d03838 00000001 c7d03994 cc84f029 c7d03a14 00000014
>>       cc853f32 cae3f0f4 00000000 cae3f000 fffffffc c7d03800 ccc6b000 00000000
>>       00000000 cc84f45c fffffffc ccafd058 cae3f000 cb65d3f8 00000000 01afd058
>> Call Trace:
>> [<c021ed64>] device_create_file+0x1c/0x2b
>> [<cc84f029>] nodemgr_register_device+0xd0/0x150 [ieee1394]
>> [<cc84f45c>] nodemgr_process_unit_directory+0x333/0x348 [ieee1394]
>> [<cc84f668>] nodemgr_probe_ne+0x183/0x37a [ieee1394]
>> [<cc850204>] nodemgr_host_thread+0x827/0x970 [ieee1394]
>> [<cc84f9dd>] nodemgr_host_thread+0x0/0x970 [ieee1394]
>> [<c01304d2>] kthread+0xc2/0xf0
>> [<c0130410>] kthread+0x0/0xf0
>> [<c01038bb>] kernel_thread_helper+0x7/0x10
>> =======================
>> Code: 83 c0 74 e8 65 08 10 00 89 e8 83 c4 10 5b 5e 5f 5d c3 85 c0 89 c1
>> 53 89 d3 74 10 83 78 30 00 0f 94 c2 85 db 0f 94 c0 08 c2 74 08 <0f> 0b
>> cc 01 d0 56 2b c0 8b 41 30 89 da b9 04 00 00 00 5b e9 5e
>> EIP: [<c01966c6>] sysfs_create_file+0x19/0x31 SS:ESP 0068:cb5f1eb8
> 
> Hmm. This is not good. Maybe the ieee1394 driver received garbage data
> from the device's configuration ROM and sysfs blew up subsequently.

No, it doesn't seem to have to do with the contents of the sysfs
attribute that was attempted to be created. It rather looks like the
kernel object for which the attribute was to be added did not exist
(anymore). But I'm not sure about this, and right now I don't see how
this can happen.

Joern, one thing you could do if you have the time is to try to
reproduce this
 - under Linux 2.6.18,
 - under Linux 2.6.19-rcX plus ieee1394 updates from
   http://me.in-berlin.de/~s5r6/linux1394/updates/.
(I will upload a new version for -rc6 within the hour, although the last
-rc5 patch should work too.) I'm afraid though that even the latest code
will feature this bug, wherever it comes from. It could also be a bug in
sysfs or driver core though.
-- 
Stefan Richter
-=====-=-==- =-== =-==-
http://arcgraph.de/sr/



