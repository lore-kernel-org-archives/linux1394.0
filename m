From: Andrew Morton <akpm@osdl.org>
Subject: Fw: [Bugme-new] [Bug 3225] New: Failure to re-scan SCSI devices
 after firewire modules loaded, doesn't see firewire disks
Message-Id: <20040816144530.2a79d787.akpm@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug 16 14:51:03 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


Begin forwarded message:

Date: Mon, 16 Aug 2004 14:42:19 -0700
From: bugme-daemon@osdl.org
To: bugme-new@lists.osdl.org
Subject: [Bugme-new] [Bug 3225] New: Failure to re-scan SCSI devices after firewire modules loaded, doesn't see firewire disks


http://bugme.osdl.org/show_bug.cgi?id=3225

           Summary: Failure to re-scan SCSI devices after  firewire modules
                    loaded, doesn't see firewire disks
    Kernel Version: 2.6.7-r14
            Status: NEW
          Severity: normal
             Owner: andmike@us.ibm.com
         Submitter: dkrajews@iupui.edu


Distribution: Gentoo
Hardware Environment:
Dell Inspiron 8200
1.9 GHz Pentium 4
30 GB Hard Disk (100 MB boot Ext2 partition, rest NTFS WindowsXP)
Western Digital 120 GB Firewire Drive (2 GB Swap, rest ext3 partitions - root,
var, user, home, data)
512 MB RAM
Nvidia Video (GeForce 440 2 Go 64MB)
Software Environment:
GCC 3.3.3r6
Gentoo-dev-sources (2.6.7-r14)

Problem Description:
Upon boot, modules are loaded SCSI first, then others as it finds them. This
fails to rescan SCSI devices, particularly for emulation and recognition of USB
or Firewire drives. Modules loaded but don't see disks off USB or firewire.
Note: you can "scsi add-single-device 0 0 0 0 > /proc/scsi/scsi" after boot or
run "rescan-scsi-bus.sh" after boot, and device works fine. The problem occurs
when booting to the firewire device before proc is mounted or bash is availble. 

I have attempted to modify the initrd.scripts so that it executes other scripts
(copied by gen_initrd.sh during gentoo's genkernel process) and executes as the
last step of "modules_scan" proceure at boot boot time. Nothing I have inserted
seems to work as the resources are only found after booting the system. Gentoo's
kernel team indicate the bug is upstream from them and to file a bug report at
kernel.org (here).

I am hoping that someone can guide me in the right direction for getting the
SCSI emulation module unloaded and reloaded if it found it before, to not load
it until the very last module so that all SCSI buses are scanned, or to come up
with a workaround that will work reliably.

An article at IBM's developerWorks describes the problem on the 2.4.X kernel:
http://www-106.ibm.com/developerworks/linux/library/l-fireboot.html?ca=dgr-lnxw06FireBoot


Steps to reproduce:
1) Install Linux with 100 MB boot partition on primary hard disk and remaining
linux partions on firewire drive.
2) Install kernel with initrd boot (initial ramdisk)
3) Install firewire drivers as modules for firewire (installing built-in to
kernel doesn't help, either)
4) Boot system - system loads firewire modules, but doesn't see any of the
/dev/sda disks. 
5) System reports as invalid sda disk( "the device /dev/sda1 is invalid" and
then requests for a root partition or go into shell). If SCSI emulation
rescanned the bus, it should see the disk.

------- You are receiving this mail because: -------
You are on the CC list for the bug, or are watching someone who is.



