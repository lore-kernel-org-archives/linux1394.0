From: Bernhard Zeller <B.Zeller@gmx.de>
Subject: Problems with installing new stack
Date: Wed, 11 Jul 2007 10:27:01 +0200
MIME-Version: 1.0
Message-Id: <200707111027.01392.B.Zeller@gmx.de>
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi there,

I'm trying to get the new stack running on Centos4. I can insert the modules 
"firewire-core" and "firewire-ohci" fine, but there aren't any files created 
in /dev. I already compared my udev configuration to that of Fedora 7, there 
doesn't seem to be much difference.

dmesg returns:

ACPI: PCI Interrupt 0000:06:02.0[A] -> GSI 18 (level, low) -> IRQ 18
firewire_ohci: Added fw-ohci device 0000:06:02.0, OHCI version 1.0
firewire_core: created new fw device fw0 (0 config rom retries, S400)
firewire_core: created new fw device fw1 (0 config rom retries, S400)
firewire_core: phy config: card 1, new root=ffc1, gap_count=5

Got any ideas?

--  Bernhard Zeller



