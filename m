Message-ID: <20040316060607.88831.qmail@web40410.mail.yahoo.com>
From: Todd <to_dd@yahoo.com>
Subject: troubles moving ieee1394 from PC to embedded platform
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 15 22:08:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hello All,

I have been running dvconnect on an x86 based desktop
system running RedHat 8 (2.4.18-14), and happily
capturing DV video to file.  I use Major 171 Minor 16
on video1394. I removed all of the libopt references
to help make dvconnect easier to compile.  I am
currently trying to move this setup to an embedded PPC
board, running Timesys (2.4.18-14), but am having
difficulty reproducing the good results.  I have
included the differences between the two setups that I
have found while trying to figure out what I'm doing
incorrectly.  If anyone has any advice, I'd be glad to
hear it.

thanks in advance,
Todd


One big difference between the two setups is devfs
_is_ on the embedded(PPC) setup, but _not_on the
RH8(x86) setup.  I went into video1394.c and changed
the MAJOR/MINOR numbers passed to devfs to try using
both combinations, ie. 171/16 and 172/0.

Initially, I was using MAJOR 171 MINOR 16 on
video1394, but received the following error:

bash-2.05# ./dvconnect > test
device = /dev/video1394/0
open video1394 device: Input/output error

When I switched to MAJOR 172  MINOR 0, the results are
a bit better:
bash-2.05# ./dvconnect > test
mask: 8000000000000000 usage: 0000000000000000
ohci1394_0: Unrecoverable error, shutting down card!

This seems closer to what I saw while running on the
PC, which is here:
=======================================================
mask: 8000000000000000 usage: 0000000000000000
video1394_0: Free iso ctx 1 found
video1394_0: Iso receive DMA: 8 buffers of size 163840
allocated for a frame size 163840, each with 41 prgs
video1394_0: iso context 1 listen on channel 63
video1394_0: On release: Iso receive context 1 stop
listening on channel 63
=======================================================

I noticed that the ohci1394.c code has different
revisions on the embedded system (PPC) vs. RH8(x86):

On PC(x86):
=======================================================
kernel: ohci1394: $Revision: 1.101 $ Ben Collins
<bcollins@debian.org>
kernel: PCI: Found IRQ 5 for device 02:08.0
kernel: ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[5] 
MMIO=[fb001000-fb001800]  Max Packet=[2048]
kernel: video1394: Installed video1394 module
ieee1394: Device added: Node[00:1023] 
GUID[08004601041b5f33]  [Sony]
ieee1394: Node 00:1023 changed to 01:1023

On embedded target (PPC):
=======================================================
kernel: ohci1394: $Revision: 1.80 $ Ben Collins
<bcollins@debian.org>
kernel: ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[7] 
MMIO=[f7f00000-f7f00800]  Max Packet=[2048]
kernel: video1394: Installed video1394 module
ieee1394: Device added: node 1:1023, GUID
00000000041b5f33

(also the GUIDs don't match between the two setups...)

This is the cat /proc/pci output for my firewire card:
======================================================
FireWire (IEEE 1394): VIA Technologies, Inc. OHCI
Compliant IEEE 1394 Host Controller (rev 70).
      IRQ 7.
      Master Capable.  Latency=128.  Max Lat=32.
      Non-prefetchable 32 bit memory at 0xf7f00000
[0xf7f007ff].
      I/O at 0xfdfff000 [0xfdfff07f].

chipset: VT6306
=====================================================

__________________________________
Do you Yahoo!?
Yahoo! Mail - More reliable, more storage, less spam
http://mail.yahoo.com



