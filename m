Subject: MacAlly external HD enclosure not working
From: Ian Soboroff <ian.soboroff@nist.gov>
Message-ID: <9cffz6cs85i.fsf@rogue.ncsl.nist.gov>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug 24 11:29:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I have a MacAlly PHR-100AC external USB2/Firewire drive enclosure
which works fine via USB, but not Firewire.  The firewire controller
on the laptop is a ohci1394.  I have the same problem under 2.6.7 and
a 2.6.8 RPM from Arjanv (2.6.8-1.525).  Here are the relevant dmesg bits:

...
ohci1394: $Rev: 1223 $ Ben Collins <bcollins@debian.org>
ACPI: PCI interrupt 0000:00:13.0[A] -> GSI 9 (level, low) -> IRQ 9
ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[9]  MMIO=[fc007000-fc0077ff]  Max
Packet=[2048]
ieee1394: Host added: ID:BUS[0-00:1023]  GUID[00000e1000b029cc]
...
ieee1394: Error parsing configrom for node 0-00:1023
ieee1394: Node changed: 0-00:1023 -> 0-01:1023

Nothing looks useful in /sys/bus/ieee1394.

Let me know if I can provide any better info.

Ian




