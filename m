Subject: scsi detect with sbp2
Mime-Version: 1.0
From: Timothy Jedlicka bonzopad <bonzo@lucent.com>
Message-Id: <20031109055010.101BC2B9B23@lucent.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov  8 21:51:08 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bonzo@lucent.com

Having a problem getting 2.4.22 to recognize my Minolta Elite II firewire 
scanner (although I doubt that matters).

I cd to /lib/modules/.../ieee1394
# insmod ./ieee1394.o
# insmod ./ohci1394.o
# insmod ./sbp2.o

In the 2.4.20 kernel with my scanner turned on, when I insmod sbp2.o it was 
detected. In 2.4.22 I can not get it to detect my scanner at module load.
I was able to run the rescan-scsi script at http://linuxwiki.de/Debian/Installa
tionPPC/firewireScan
 
then the scanner was detected.  

Let me know if/how I can help debug this (if it is truly a problem) - just 
need some pointers of what information someone needs. Do you want a bug report?

Here is the failing 2.4.22 syslog:

Nov  8 23:10:27 l: ohci1394: $Rev: 1010 $ Ben Collins
<bcollins@debian.org>
Nov  8 23:10:27 l: PCI: Enabling device 00:07.0 (0014 -> 0016)
Nov  8 23:10:27 l: PCI: Found IRQ 10 for device 00:07.0
Nov  8 23:10:27 l: PCI: Sharing IRQ 10 with 00:05.0
Nov  8 23:10:27 l: PCI: Sharing IRQ 10 with 00:09.2
Nov  8 23:10:27 l: PCI: Sharing IRQ 10 with 00:0e.0
Nov  8 23:10:27 l: ohci1394_0: OHCI-1394 1.1 (PCI): IRQ=[10] 
MMIO=[db800000-db8007ff]  Max Packet=[2048]
Nov  8 23:10:27 l: ieee1394: Node added: ID:BUS[0-00:1023] 
GUID[00206b4004000000]
Nov  8 23:10:27 l: ieee1394: Host added: ID:BUS[0-01:1023]
GUID[00e018000008e354]

Then I insmod sbp2.o

Nov  8 23:11:01 l: sbp2: $Rev: 1010 $ Ben Collins <bcollins@debian.org>
Nov  8 23:11:01 l: scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
Nov  8 23:11:01 l: ieee1394: sbp2: Logged into SBP-2 device
Nov  8 23:11:01 l: ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max 
payload [2048]

But no scanner, after running the script the syslog shows:

Nov  8 23:36:02 l: scsi singledevice 0 0 1 0
Nov  8 23:36:02 l: scsi singledevice 0 0 2 0
Nov  8 23:36:02 l: scsi singledevice 0 0 3 0
Nov  8 23:36:02 l: scsi singledevice 0 0 4 0
Nov  8 23:36:02 l: scsi singledevice 0 0 5 0
Nov  8 23:36:02 l: scsi singledevice 0 0 6 0
Nov  8 23:36:02 l: scsi singledevice 0 0 7 0
Nov  8 23:36:02 l: scsi singledevice 1 0 0 0
Nov  8 23:36:02 l:   Vendor: MINOLTA   Model: FS-V2             Rev: 1.11
Nov  8 23:36:02 l:   Type:   Scanner                            ANSI SCSI 
revision: 02
Nov  8 23:36:02 l: scsi singledevice 1 0 1 0
Nov  8 23:36:02 l: scsi singledevice 1 0 2 0
Nov  8 23:36:02 l: scsi singledevice 1 0 3 0
Nov  8 23:36:02 l: scsi singledevice 1 0 4 0
Nov  8 23:36:02 l: scsi singledevice 1 0 5 0
Nov  8 23:36:02 l: scsi singledevice 1 0 6 0
Nov  8 23:36:02 l: scsi singledevice 1 0 7 0





-----
Timothy Jedlicka, bonzo@lucent.com, 1-630-713-4436, AOL-IM=bonzowork
Network Entomologist, Lucent Technologies, Testers For Hire





