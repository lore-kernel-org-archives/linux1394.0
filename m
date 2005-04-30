From: Andrew Morton <akpm@osdl.org>
Subject: Fw: [Bugme-new] [Bug 4567] New: capturing from dv-camera (firewire)
 to external USB2 hard-disk causes lockup
Message-Id: <20050430152318.27d23151.akpm@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 30 15:24:36 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: tuimonen@cc.hut.fi


Begin forwarded message:

Date: Sat, 30 Apr 2005 15:19:35 -0700
From: bugme-daemon@osdl.org
To: bugme-new@lists.osdl.org
Subject: [Bugme-new] [Bug 4567] New: capturing from dv-camera (firewire) to external USB2 hard-disk causes lockup


http://bugme.osdl.org/show_bug.cgi?id=4567

           Summary: capturing from dv-camera (firewire) to external USB2
                    hard-disk causes lockup
    Kernel Version: 2.6.11.6
            Status: NEW
          Severity: high
             Owner: bcollins@debian.org
         Submitter: tuimonen@cc.hut.fi


Distribution: Debian unstable
Hardware Environment: Athlon XP

pci firewire card:
0000:00:0c.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host
Controller (rev 46) (prog-if 10 [OHCI])
        Subsystem: VIA Technologies, Inc. IEEE 1394 Host Controller
        Flags: bus master, medium devsel, latency 32, IRQ 3
        Memory at ee002000 (32-bit, non-prefetchable) [size=2K]
        I/O ports at c800 [size=128]
        Capabilities: [50] Power Management version 2

pci usb2.0-card:
0000:00:0d.2 USB Controller: VIA Technologies, Inc. USB 2.0 (rev 51) (prog-if 20
[EHCI])
        Subsystem: VIA Technologies, Inc. (Wrong ID): Unknown device 1234
        Flags: bus master, medium devsel, latency 32, IRQ 10
        Memory at ee003000 (32-bit, non-prefetchable) [size=256]
        Capabilities: [80] Power Management version 2

Software Environment: dvgrab 1.7 & 2.0
Problem Description: 

I'm using dvgrab to capture digital video from dv-camera by firewire. It works
fine, unless I capture the video directly to an external USB2.0 hard disk.
System log says:

ohci1394: fw-host0: IR DMA error - OHCI error code 0x05

multiple times (around 20) and then comes the lockup. Magic sysrq works, but I
don't have the output to put here.

Steps to reproduce:

Connect dv-camera to firewire port
Connect external hard drive to usb2 port
use dvgrab to capture video directly to the external hd




output from scripts/ver_linux:
Gnu C                  3.3.5
Gnu make               3.80
binutils               2.15
util-linux             2.12p
mount                  2.12p
module-init-tools      3.2-pre1
e2fsprogs              1.37
reiserfsprogs          3.6.19
reiser4progs           line
nfs-utils              1.0.7
Linux C Library        2.3.2
Dynamic linker (ldd)   2.3.2
Procps                 3.2.5
Net-tools              1.60
Console-tools          0.2.3
Sh-utils               5.2.1
udev                   056
Modules Loaded         radeon iptable_filter ehci_hcd uhci_hcd snd_ice1712
snd_ice17xx_ak4xxx snd_ak4xxx_adda snd_cs8427 snd_ac97_codec snd_pcm_oss
snd_mixer_oss snd_pcm snd_timer snd_page_alloc snd_i2c snd_mpu401_uart
snd_rawmidi snd_seq_device snd parport_pc lp thermal processor realtime
iptable_nat sbp2 dv1394 raw1394 ohci1394 ieee1394 vfat fat ide_scsi sg sr_mod
cdrom usb_storage scsi_mod 8139too mii crc32 parport

------- You are receiving this mail because: -------
You are on the CC list for the bug, or are watching someone who is.



