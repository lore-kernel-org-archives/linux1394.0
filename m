Message-ID: <404F9B4B.7090803@controlnet.com>
From: Mark Knecht <mknecht@controlnet.com>
MIME-Version: 1.0
Subject: SB Audigy mp3 OK under 2.6
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 10 15:07:29 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Ben,
    I don't know if it actually works, but at least the problem where 
the SB is generating interrupts and throwing messages all the time seems 
to be gone under 2.6.3.

   I'm a little confused by the following snippet from dmesg and lspci:


ohci1394: $Rev: 1097 $ Ben Collins <bcollins@debian.org>
ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[11] 
MMIO=[d6800000-d68007ff]  Max Packet=[2048]
ohci1394: fw-host1: OHCI-1394 1.0 (PCI): IRQ=[10] 
MMIO=[d5800000-d58007ff]  Max Packet=[2048]
raw1394: /dev/raw1394 device initialized
ieee1394: Host added: ID:BUS[1-00:1023]  GUID[080050c500014229]

Gentoo2 root # lspci


00:0a.2 FireWire (IEEE 1394): Creative Labs SB Audigy FireWire Port 
(prog-if 10 [OHCI])
         Subsystem: Creative Labs SB Audigy FireWire Port
         Flags: bus master, medium devsel, latency 32, IRQ 11
         Memory at d6800000 (32-bit, non-prefetchable) [size=2K]
         Memory at d6000000 (32-bit, non-prefetchable) [size=16K]
         Capabilities: [44] Power Management version 2

00:0b.0 FireWire (IEEE 1394): Texas Instruments TSB12LV23 IEEE-1394 
Controller (prog-if 10 [OHCI])
         Subsystem: Ads Technologies Inc: Unknown device 0000
         Flags: bus master, medium devsel, latency 32, IRQ 10
         Memory at d5800000 (32-bit, non-prefetchable) [size=2K]
         Memory at d5000000 (32-bit, non-prefetchable) [size=16K]
         Capabilities: [44] Power Management version 1


Is it true that the TI 12LV23 is OHCI 1.0, but the Audigy is 1.1?

Also, should there not be a GUID for bus 0? Or is it the same as the one 
for bus 1 and we only show it one time?

Thanks,
Mark



