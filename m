Message-Id: <200305041933.h44JXlgB008072@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: sbp2 hotplugging (was Re: ieee1394 patch)
In-Reply-To: <1048187043.16984.48.camel@localhost>
MIME-Version: 1.0
Content-Type: MULTIPART/mixed; BOUNDARY="-1463798016-1804289383-1052076868=:1050"
Content-Transfer-Encoding: BINARY
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May  4 12:36:26 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

---1463798016-1804289383-1052076868=:1050
Content-Type: TEXT/plain; charset=us-ascii

On 20 Mar, Dan Dennedy added...
> support for a module-specific script directory. This is especially
> useful for sbp2 to invoke the popular rescan-scsi-bus.sh script, 
> /etc/hotplug/ieee1394/sbp2 script:
> 
> #!/bin/bash
> if [ "${ACTION}" = "add" ]; then
> 	. rescan-scsi-bus.sh
> else
> 	. rescan-scsi-bus.sh -r
> fi
> 
> Similarly, a dv1394 script could launch Kino on add, and a video1394
> script could launch Coriander on add.

Attached is a version of /etc/hotplug/ieee1394/sbp2 that utilizes
the host parameter of rescan-scsi-bus.sh and tries to serialize
the rescanning.

Some problems I mention in the comments of the script are, of
course, avoided by Erik Andersen's scsi hotplug patch:
http://sourceforge.net/mailarchive/message.php?msg_id=4451817
(I have not yet tested the patch myself.)

When I played with the hotplug helper script and 3 SBP-2 nodes
and a hub today, the system hung several times when this script
was run. The software is kernel.org's 2.4.21-rc1 and
ieee1394-913.

Two times a null pointer reference was logged, and the trace
listed symbols of another SCSI host (usb-storage). When this
happened the second time I had usb-storage already unloaded,
so I speculate there is a problem in scsi mid level. (There is no
locking in the original scsi rescan routines, as Erik Andersen
pointed out.)

On another occasion, the system froze without syslog messages.
Another time it froze after these strange lines (notice the
"resize_dma_pool" printk's from scsi mid level):

May  4 19:43:01 york kernel: ieee1394: sbp2: Node 00:1023: Using 36byte inquiry workaround
May  4 19:43:01 york kernel: ieee1394: sbp2: Logged into SBP-2 device
May  4 19:43:01 york kernel: ieee1394: sbp2: Node[00:1023]: Max speed [S400] - Max payload [1024]
May  4 19:43:01 york kernel: ieee1394: sbp2: Logged into SBP-2 device
May  4 19:43:01 york kernel: ieee1394: sbp2: Node[01:1023]: Max speed [S400] - Max payload [1024]
May  4 19:43:02 york kernel: scsi singledevice 0 0 0 0
May  4 19:43:02 york kernel:   Vendor: "DViCO"   Model: MOMOBAY CX-1      Rev: REV2
May  4 19:43:02 york kernel:   Type:   Direct-Access                      ANSI SCSI revision: 02
May  4 19:43:02 york kernel: scsi singledevice 0 0 1 0
May  4 19:43:02 york kernel:   Vendor: Maxtor 4  Model: G120J6            Rev:     
May  4 19:43:02 york kernel:   Type:   Direct-Access                      ANSI SCSI revision: 06
May  4 19:43:02 york kernel: scsi singledevice 0 0 2 0
May  4 19:43:02 york kernel: ieee1394: unsolicited response packet received
May  4 19:43:02 york kernel: ieee1394: contents: ffc30d60 ffc20000 00000000 f700ff00
May  4 19:43:06 york kernel: scsi singledevice 0 0 0 0
May  4 19:43:06 york kernel:   Vendor: "DViCO"   Model: MOMOBAY CX-1      Rev: REV2
May  4 19:43:06 york kernel:   Type:   Direct-Access                      ANSI SCSI revision: 02
May  4 19:43:06 york kernel: resize_dma_pool: unknown device type -1
May  4 19:43:06 york kernel: scsi singledevice 0 0 0 0
May  4 19:43:06 york kernel:   Vendor: "DViCO"   Model: MOMOBAY CX-1      Rev: REV2
May  4 19:43:06 york kernel:   Type:   Direct-Access                      ANSI SCSI revision: 02
May  4 19:43:06 york kernel: resize_dma_pool: unknown device type -1
May  4 19:43:06 york kernel: scsi singledevice 0 0 0 0
May  4 19:43:06 york kernel:   Vendor: "DViCO"   Model: MOMOBAY CX-1      Rev: REV2
May  4 19:43:06 york kernel:   Type:   Direct-Access                      ANSI SCSI revision: 02
May  4 19:43:06 york kernel: resize_dma_pool: unknown device type -1
May  4 19:43:06 york kernel: scsi singledevice 0 0 1 0
May  4 19:43:06 york kernel:   Vendor: Maxtor 4  Model: G120J6            Rev:     
May  4 19:43:06 york kernel:   Type:   Direct-Access                      ANSI SCSI revision: 06
May  4 19:43:06 york kernel: resize_dma_pool: unknown device type -1
May  4 19:43:06 york kernel: scsi singledevice 0 0 1 0
May  4 19:43:06 york kernel:   Vendor: Maxtor 4  Model: G120J6            Rev:     
May  4 19:43:06 york kernel:   Type:   Direct-Access                      ANSI SCSI revision: 06
May  4 19:43:06 york kernel: resize_dma_pool: unknown device type -1
May  4 19:43:06 york kernel: ieee1394: sbp2: Logged into SBP-2 device
May  4 19:43:06 york kernel: ieee1394: sbp2: Node[02:1023]: Max speed [S400] - Max payload [1024]
May  4 19:43:06 york insmod: insmod: a module named sbp2 already exists
May  4 19:43:06 york insmod: insmod: insmod /lib/modules/2.4.21-rc1/kernel/drivers/ieee1394-913/sbp2.o failed
May  4 19:43:06 york insmod: insmod: insmod sbp2 failed


Another time I provoked an oops by a "modprobe -r sbp2 raw1394
ohci1394 ieee1394" short after a "modprobe ohci1394". All
external nodes were connected before modprobe ohci1394, and the
hotplug 'add'-event calls were not completed when sbp2 (or
ohci1394) wasto be removed. I wonder if this is a race condition
in sbp2 or in scsi:

May  4 20:53:54 york kernel: ohci1394: $Rev: 896 $ Ben Collins <bcollins@debian.org>
May  4 20:53:54 york kernel: ohci1394_0: Unexpected PCI resource length of 1000!
May  4 20:53:54 york kernel: ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[5]  MMIO=[10800000-108007ff]  Max Packet=[1024]
May  4 20:53:54 york kernel: ieee1394: Device added: Node[00:1023]  GUID[0001041010004beb]  ["DViCO" ]
May  4 20:53:54 york kernel: ieee1394: Device added: Node[01:1023]  GUID[0001d2000003534e]  [Oxford Semiconductor Ltd.   ]
May  4 20:53:54 york kernel: ieee1394: Device added: Node[02:1023]  GUID[00a0b80300002142]  [LSI Logic]
May  4 20:53:54 york kernel: ieee1394: Host added: Node[03:1023]  GUID[00d0f5200800613d]  [Linux OHCI-1394]
May  4 20:53:55 york kernel: SCSI subsystem driver Revision: 1.00
May  4 20:53:55 york insmod: insmod: a module named scsi_mod already exists
May  4 20:53:55 york insmod: insmod: insmod /lib/modules/2.4.21-rc1/kernel/drivers/scsi/scsi_mod.o failed
May  4 20:53:55 york insmod: insmod: insmod sbp2 failed
May  4 20:53:55 york kernel: ieee1394: ConfigROM quadlet transaction error for node 04:1023
May  4 20:53:55 york kernel: scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices
May  4 20:53:55 york kernel: ieee1394: sbp2: Node 00:1023: Using 36byte inquiry workaround
May  4 20:53:55 york kernel: ieee1394: sbp2: Logged into SBP-2 device
May  4 20:53:55 york kernel: ieee1394: sbp2: Node[00:1023]: Max speed [S400] - Max payload [1024]
May  4 20:53:55 york kernel: ieee1394: sbp2: Logged into SBP-2 device
May  4 20:53:55 york kernel: ieee1394: sbp2: Node[01:1023]: Max speed [S400] - Max payload [1024]
May  4 20:53:55 york kernel: scsi singledevice 0 0 0 0
May  4 20:53:55 york kernel:   Vendor: "DViCO"   Model: MOMOBAY CX-1      Rev: REV2
May  4 20:53:55 york kernel:   Type:   Direct-Access                      ANSI SCSI revision: 02
May  4 20:53:55 york kernel: scsi singledevice 0 0 1 0
May  4 20:53:55 york kernel:   Vendor: Maxtor 4  Model: G120J6            Rev:     
May  4 20:53:55 york kernel:   Type:   Direct-Access                      ANSI SCSI revision: 06
May  4 20:53:56 york kernel: scsi singledevice 0 0 2 0
May  4 20:53:56 york kernel: ieee1394: unsolicited response packet received - np
May  4 20:53:56 york kernel: ieee1394: contents: ffc30d60 ffc20000 00000000 f700ff00
May  4 20:53:56 york kernel: ieee1394: sbp2: Logged into SBP-2 device
May  4 20:53:56 york kernel: ieee1394: sbp2: Node[02:1023]: Max speed [S400] - Max payload [1024]
May  4 20:53:57 york kernel: ieee1394: sbp2: Logged out of SBP-2 device
May  4 20:53:57 york last message repeated 2 times
May  4 20:53:57 york kernel: SCSI device not inactive - rq_status=65535, target=2, pid=10, state=4106, owner=260.
May  4 20:53:57 york kernel: Device busy???
May  4 20:53:57 york kernel: ieee1394: Device removed: Node[00:1023]  GUID[0001041010004beb]  ["DViCO" ]
May  4 20:53:57 york kernel: ieee1394: Device removed: Node[01:1023]  GUID[0001d2000003534e]  [Oxford Semiconductor Ltd.   ]
May  4 20:53:57 york kernel: ieee1394: Device removed: Node[02:1023]  GUID[00a0b80300002142]  [LSI Logic]
May  4 20:53:58 york kernel: ieee1394: Host removed: Node[03:1023]  GUID[00d0f5200800613d]  [Linux OHCI-1394]
May  4 20:53:58 york kernel: scsi singledevice 0 0 3 0
May  4 20:53:58 york kernel: Unable to handle kernel NULL pointer dereference at virtual address 000005d3
May  4 20:53:58 york kernel:  printing eip:
May  4 20:53:58 york kernel: 000005d3
May  4 20:53:58 york kernel: *pde = 00000000
May  4 20:53:58 york kernel: Oops: 0000
May  4 20:53:58 york kernel: CPU:    0
May  4 20:53:58 york kernel: EIP:    0010:[<000005d3>]    Not tainted
May  4 20:53:58 york kernel: EFLAGS: 00010097
May  4 20:53:58 york kernel: eax: 000005d3   ebx: 00000297   ecx: 00000000   edx: 0000000c
May  4 20:53:58 york kernel: esi: c919a9d4   edi: c494d200   ebp: c8a255e0   esp: c510bc84
May  4 20:53:58 york kernel: ds: 0018   es: 0018   ss: 0018
May  4 20:53:58 york kernel: Process sbp2 (pid: 14941, stackpage=c510b000)
May  4 20:53:58 york kernel: Stack: ca903742 c494d200 ca9095c8 c494d200 c919a9d4 c919a980 c494d2b8 00000000 
May  4 20:53:58 york kernel:        ca90ae21 c494d200 c494d200 00000286 c974ae18 c919a980 c510bda4 c974ae38 
May  4 20:53:58 york kernel:        c919a9d4 00000000 c8a255e0 c974ae00 ca90a2b6 c974ae18 c974ae18 00000258 
May  4 20:53:58 york kernel: Call Trace:    [usbcore:usb_devfs_handle+180238/51027370] [usbcore:usb_devfs_handle+204436/51003172] [usbcore:usb_devfs_handle+210669/50996939] [usbcore:usb_devfs_handle+207746/50999862] [usbcore:usb_devfs_handle+207818/50999790]
May  4 20:53:58 york kernel:   [usbcore:usb_devfs_handle+180967/51026641] [usbcore:usb_devfs_handle+180574/51027034] [usbcore:usb_devfs_handle+178516/51029092] [usbcore:usb_devfs_handle+221792/50985816] [usbcore:usb_devfs_handle+209896/50997712] [blk_init_queue+135/144]
May  4 20:53:58 york kernel:   [elevator_linus_merge+0/348] [usbcore:usb_devfs_handle+220778/50986830] [vmtruncate+157/292] [inode_setattr+166/176] [vsnprintf+931/996] [release_console_sem+115/120]
May  4 20:53:58 york kernel:   [printk+255/276] [usbcore:usb_devfs_handle+185046/51022562] [usbcore:usb_devfs_handle+225324/50982284] [usbcore:usb_devfs_handle+185205/51022403] [proc_file_write+42/56] [sys_write+150/240]
May  4 20:53:58 york kernel:   [system_call+51/64]
May  4 20:53:58 york kernel: 
May  4 20:53:58 york kernel: Code:  Bad EIP value.


Sometimes it was possible to bail out with SysRq when the system
froze, sometimes not.

The simple, imperfect locking I put into the hotplug helper
script seems to help a bit for devices that don't like a SCSI
inquiry immediately after sbp2 logged in --- but it does not
prevent the kernel lockups.

Before I deployed this script I used to run rescan-scsi-bus.sh
manually. I have not seen kernel lockups or oopses before I
deployed this script (after the recent fixes for nodemgr, that
is).

The conclusion: Do not use the add-single-device method in
production = do not use sbp2 in production (because sbp2 is
useless without this method) --- or, at least, do not use the
add-single-device method in automated scripts...
-- 
Stefan Richter
-=====-=--== -=-= --=--
http://arcgraph.de/sr/

---1463798016-1804289383-1052076868=:1050
Content-Type: TEXT/plain; name=sbp2
Content-Description: /etc/hotplug/ieee1394/sbp2
Content-Disposition: attachment; filename=sbp2

#!/bin/bash
#
# /etc/hotplug/ieee1394/sbp2 --- SBP-2 hotplug helper.
# 
# With kernel 2.4, the only way to add or remove devices from
# an existing SCSI bus is to write {add,remove}-single-device
# directives to /proc. The sbp2 driver cannot easily do it
# itself, thus intervention from userland is necessary.
#
# Requires:
# - /etc/hotplug/ieee1394.agent v 1.9 2003/04/18 or later
#   http://linux-hotplug.sourceforge.net/
# - rescan-scsi-bus.sh
#   http://www.garloff.de/kurt/linux/rescan-scsi-bus.sh
#
# Optional:
# - scsimon driver
#   http://www.torque.net/scsi/scsimon.html
#
# Bugs:
# - remove-single-device is issued for every SBP-2 device
#   regardless if it is actually to be removed
# - sleep timeouts may still be too short
# - rescans only IDs 0...7 (...15)
# - the add-single-device method seems to be vulnerable
#   to race conditions, read: scsi mid layer may crash


modprobe scsimon


# skip for kernel 2.5+
grep 'Linux version 2\.4\.' /proc/version >/dev/null || exit 0


RESCAN="/bin/rescan-scsi-bus.sh"
[ "${ACTION}" = "remove" ] && RESCAN="${RESCAN} -r"
# uncomment if you need IDs 0...15:
#RESCAN="${RESCAN} -w"

LOCK="/var/lock/subsys/hotplug.sbp2rescan"


# Defer the scsi rescanning because some devices like a pause
# between login and inquiry (ACTION add) or, respectively, to
# wait for sbp2 to logout (ACTION remove) .
sleep 2


# Defer if another rescan is still running.
LOCKCOUNT=3
while [ -e "${LOCK}" ]; do
    sleep 1
    let "--LOCKCOUNT" || break
done
touch "${LOCK}"


# The sbp2 host may have vanished during all the delays.
if ls /proc/scsi/ | grep sbp2 >/dev/null; then
    for HOST in "/proc/scsi/sbp2_*/*"; do
        touch "${LOCK}"
        source ${RESCAN} `basename ${HOST}`
    done
fi


rm "${LOCK}"

---1463798016-1804289383-1052076868=:1050--



