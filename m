From: Christian Iversen <chrivers@iversen-net.dk>
Subject: My firewire card doesn't work. Is the chipset supported?
MIME-Version: 1.0
Message-Id: <200403302259.45380.chrivers@iversen-net.dk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 30 13:00:00 2004
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

'evening all. I have just bought a combined USB2/Firewire card, which I 
thought would work with linux. And well, the usb part does :)

Here's some info:

uname -a
Linux boreas.iversen-net.dk 2.6.3 #18 SMP Tue Mar 30 20:10:10 UTC 2004 i686 
unknown

lspci

00:00.0 Host bridge: VIA Technologies, Inc. VT8653 Host Bridge
00:01.0 PCI bridge: VIA Technologies, Inc. VT8633 [Apollo Pro266 AGP]
00:08.0 Ethernet controller: Intel Corp. 82557/8/9 [Ethernet Pro 100] (rev 08)
00:09.0 RAID bus controller: Promise Technology, Inc. 20265 (rev 02)
00:0a.0 SCSI storage controller: Adaptec AHA-2940U/UW/D / AIC-7881U (rev 01)
00:0b.0 USB Controller: ALi Corporation USB 1.1 Controller (rev 03)
00:0b.1 USB Controller: ALi Corporation USB 1.1 Controller (rev 03)
00:0b.2 USB Controller: ALi Corporation USB 1.1 Controller (rev 03)
00:0b.3 USB Controller: ALi Corporation USB 2.0 Controller (rev 01)
00:0b.4 FireWire (IEEE 1394): ALi Corporation M5253 P1394 OHCI 1.1 Controller
00:0c.0 Ethernet controller: National Semiconductor Corporation DP83820 
10/100/1000 Ethernet Controller
00:0e.0 Multimedia audio controller: Ensoniq 5880 AudioPCI (rev 02)
00:0f.0 Unknown mass storage controller: Promise Technology, Inc. 20268 (rev 
02)
00:11.0 ISA bridge: VIA Technologies, Inc. VT8233 PCI to ISA Bridge
00:11.1 IDE interface: VIA Technologies, Inc. VT82C586A/B/VT82C686/A/B/VT8233/
A/C/VT8235 PIPC Bus Master IDE (rev 06)
00:11.2 USB Controller: VIA Technologies, Inc. USB (rev 1b)
00:11.3 USB Controller: VIA Technologies, Inc. USB (rev 1b)
00:11.4 USB Controller: VIA Technologies, Inc. USB (rev 1b)
01:00.0 VGA compatible controller: Matrox Graphics, Inc. MGA G400 AGP (rev 04)


The problem: I have an external maxtor HDD which I cannot connect through 
firewire (the sbp2 module)

excerpt from dmesg:

Mar 30 19:48:43 boreas kernel: sbp2: $Rev: 1096 $ Ben Collins 
<bcollins@debian.org>
Mar 30 19:48:43 boreas kernel: scsi5 : SCSI emulation for IEEE-1394 SBP-2 
Devices
Mar 30 19:49:04 boreas kernel: ieee1394: sbp2: Error logging into SBP-2 device 
- login timed-out

This "login timed-out" message always appear when I modprobe the sbp module. 
I'm sure that's the symptom, but I don't know what the actual problem is. 

Here's another part:

Mar 30 19:09:03 boreas kernel: sbp2: $Rev: 1096 $ Ben Collins 
<bcollins@debian.org>
Mar 30 19:09:03 boreas kernel: Console: switching to colour frame buffer 
device 128x48
Mar 30 19:09:03 boreas kernel: ieee1394: Host added: ID:BUS[0-00:1023]  
GUID[0090e67880000083]
Mar 30 19:09:03 boreas kernel: ieee1394: Node added: ID:BUS[0-01:1023]  
GUID[0010b920001f617b]
Mar 30 19:09:03 boreas kernel: ieee1394: The root node is not cycle master 
capable; selecting a new root node and resetting...
Mar 30 19:09:03 boreas kernel: ieee1394: Node changed: 0-01:1023 -> 0-00:1023
Mar 30 19:09:03 boreas kernel: ieee1394: Node changed: 0-00:1023 -> 0-01:1023
... (non-firewire related lines)
Mar 30 19:09:14 boreas kernel: ieee1394: sbp2: Error logging into SBP-2 device 
- login timed-out
Mar 30 19:09:35 boreas kernel: ieee1394: sbp2: Error logging into SBP-2 device 
- login timed-out
Mar 30 19:12:03 boreas kernel: ieee1394: Node changed: 0-01:1023 -> 0-00:1023

That last line ("node changed") was when I removed the cable from the external 
disk. 


I tried compiling the latest snapshot but failed with 2 unknown functions:

"pci_dma_sync_sg_for_cpu" and "pci_dma_sync_sg_for_device"

Can anybody help me?

-- 
Regards,
Christian Iversen



