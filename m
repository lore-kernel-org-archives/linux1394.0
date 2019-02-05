Date: Tue, 5 Feb 2019 22:14:00 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Content of buffer for receive_multichannel ctx in userspace
Message-ID: <20190205131400.GA25766@workstation>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stefanr@s5r6.in-berlin.de, clemens@ladisch.de
Cc: linux1394-devel@lists.sourceforge.net

Hi Stefan and Clemens,

Recently I work for libhinawa to sniff isochronous packet in userspace.
For FW_CDEV_ISO_CONTEXT_RECEIVE I achieve it, however for
FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL, libhinawa gets wrong result
to parse mapped buffer for packet.

I suspect that it is wrong to parse content of buffer for
FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL ctx, however I cannot find good
exaple to parse it. I'd like you to give advice.

The code is in my remote branch named 'topic/iso-ctx'[1]. This library is
designed to work with gobject introspection and in this time I wrote
simple Python 3 script to test[2].

As a result, in a case of FW_CDEV_ISO_CONTEXT_RECEIVE:

sec cycle ch len cip1     cip2
  0  1611  0  80 020300b1 9001ffff
  0  1612  0  68 020300b7 9001f19e
  0  1613  0  80 020300bc 90010709
  0  1614  0  68 020300c2 9001ffff
  0  1615  0  80 020300c7 90012073
  0  1616  0  68 020300cd 900135dd

During the same packet streaming, in a case of
FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL:

sec cycle ch len cip1     cip2
  0     0 32 12938 cf7f0000 50618a32
  0     0 33 12938 cf7f0000 c0618a32
  0     0 33 12938 cf7f0000 30628a32
  0     0 34 12938 cf7f0000 a0628a32

I use two 1394 OHCI controller on the same physical machine wired by a
cable, but one is used by vfio-pci for virtual machine via PCI-passthrough
(monitored by KVM/QEMU). In the virtual machine, the above program runs.

+------------------------+
| +--------------------+ |
| |libhinawa(sniff 0ch)| |
| |     /dev/fw2       | |
| |   firewire-ohci    | |
| +--Virtual Machine --+ |
|         |              |
|      vfio-pci --- 1394 OHCI ====+
|                                 | wired by cable
| firewire-ohci --- 1394 OHCI ==+=+
|      |                 |  |
|   snd-oxfw (tx to 0ch) | TASCAM FireOne (handle 0ch)
+------------------------+
     physical machine

Another is used by firewire-ohci module in host machine. In this
machine, ALSA OXFW driver handles TASCAM FireOne on the IEEE 1394 bus.
The driver transfers packets with IEC 61883-1/6 payload for isochronous
channel 0. Sampling transmission frequency is 44100 and 3 quadlets per
data block.

1394 OHCI for virtual machine:

01:00.0 PCI bridge [0604]: Texas Instruments XIO2213A/B/XIO2221 PCI Express to PCI Bridge [Cheetah Express] [104c:823e] (rev 01) (prog-if 00 [Normal decode])
        Flags: bus master, fast devsel, latency 0
        Memory at fce00000 (32-bit, non-prefetchable) [size=4K]
        Bus: primary=01, secondary=02, subordinate=02, sec-latency=32
        Memory behind bridge: fcd00000-fcdfffff
        Capabilities: <access denied>

02:00.0 FireWire (IEEE 1394) [0c00]: Texas Instruments XIO2213A/B/XIO2221 IEEE-1394b OHCI Controller [Cheetah Express] [104c:823f] (rev 01) (prog-if 10 [OHCI])
        Subsystem: Device [3412:7856]
        Flags: bus master, 66MHz, medium devsel, latency 64, IRQ 96
        Memory at fcd04000 (32-bit, non-prefetchable) [size=2K]
        Memory at fcd00000 (32-bit, non-prefetchable) [size=16K]
        Capabilities: <access denied>
        Kernel driver in use: vfio-pci
        Kernel modules: firewire_ohci


1394 OHCI for host machine:

0a:00.0 PCI bridge [0604]: Texas Instruments XIO2213A/B/XIO2221 PCI Express to PCI Bridge [Cheetah Express] [104c:823e] (rev 01) (prog-if 00 [Normal decode])
        Flags: bus master, fast devsel, latency 0
        Memory at fc400000 (32-bit, non-prefetchable) [size=4K]
        Bus: primary=0a, secondary=0b, subordinate=0b, sec-latency=32
        Memory behind bridge: fc300000-fc3fffff
        Capabilities: <access denied>

0b:00.0 FireWire (IEEE 1394) [0c00]: Texas Instruments XIO2213A/B/XIO2221 IEEE-1394b OHCI Controller [Cheetah Express] [104c:823f] (rev 01) (prog-if 10 [OHCI])
        Subsystem: Texas Instruments XIO2213A/B/XIO2221 IEEE-1394b OHCI Controller [Cheetah Express] [104c:823f]
        Flags: bus master, 66MHz, medium devsel, latency 64, IRQ 36
        Memory at fc304000 (32-bit, non-prefetchable) [size=2K]
        Memory at fc300000 (32-bit, non-prefetchable) [size=16K]
        Capabilities: <access denied>
        Kernel driver in use: firewire_ohci
        Kernel modules: firewire_ohci


[1] https://github.com/takaswie/libhinawa/tree/topic/iso-ctx
[2] https://gist.github.com/takaswie/1fd336cdc5c4c1d82fd07b19b9a2c354


Thanks

Takashi Sakamoto



