Message-ID: <4697CD52.3060707@s5r6.in-berlin.de>
Date: Fri, 13 Jul 2007 21:06:58 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Problems with installing new stack
References: <200707111027.01392.B.Zeller@gmx.de>
In-Reply-To: <200707111027.01392.B.Zeller@gmx.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bernhard Zeller <B.Zeller@gmx.de>
Cc: linux1394-devel@lists.sourceforge.net

Bernhard Zeller wrote:
> I'm trying to get the new stack running on Centos4. I can insert the modules 
> "firewire-core" and "firewire-ohci" fine, but there aren't any files created 
> in /dev. I already compared my udev configuration to that of Fedora 7, there 
> doesn't seem to be much difference.

All I can say is that it magically works on Gentoo with its udev 104-r12
package.  I don't know which forces are at work.

> dmesg returns:
> 
> ACPI: PCI Interrupt 0000:06:02.0[A] -> GSI 18 (level, low) -> IRQ 18
> firewire_ohci: Added fw-ohci device 0000:06:02.0, OHCI version 1.0
> firewire_core: created new fw device fw0 (0 config rom retries, S400)
> firewire_core: created new fw device fw1 (0 config rom retries, S400)
> firewire_core: phy config: card 1, new root=ffc1, gap_count=5

Looks good.
-- 
Stefan Richter
-=====-=-=== -=== -==-=
http://arcgraph.de/sr/



