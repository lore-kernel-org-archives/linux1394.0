Message-ID: <48DA37FE.3050604@s5r6.in-berlin.de>
Date: Wed, 24 Sep 2008 14:52:14 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 11638] New: firewire_ohci: probe of 0000:01:0a.0 failed
	with error -5
References: <bug-11638-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-11638-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know:

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=11638
> 
>            Summary: firewire_ohci: probe of 0000:01:0a.0 failed with error -
>                     5
>            Product: Drivers
>            Version: 2.5
>      KernelVersion: 2.6.27-0.347.rc7.git1.fc10.i686
>           Platform: All
>         OS/Version: Linux
>               Tree: Fedora
>             Status: NEW
>           Severity: normal
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: sangu.gnome@gmail.com
> 
> 
> kernel version:
> Distribution: Fedora
> Hardware Environment:
> CPU : AMD Phenom X4 9850BE
> MB : ASUS m3n78 pro
> MB Chipset : nForce 730a
> FireWire (IEEE 1394): Agere Systems FW323 (rev 70)
> 
> Problem Description:
> $ dmesg 
> [...]
> ACPI: PCI Interrupt Link [APC4] enabled at IRQ 19
> firewire_ohci 0000:01:0a.0: PCI INT A -> Link[APC4] -> GSI 19 (level, low) ->
> IR
> Q 19
> gameport: EMU10K1 is pci0000:01:09.1/gameport0, io 0xc800, speed 562kHz
> firewire_ohci: failed to set phy reg bits.
> firewire_ohci 0000:01:0a.0: PCI INT A disabled
> firewire_ohci: probe of 0000:01:0a.0 failed with error -5
> [...]
> 
> device name doesn't  be creatived  in /dev/

The reporter also uploaded the output of lspci and dmesg to the bug entry.
-- 
Stefan Richter
-=====-==--- =--= ==---
http://arcgraph.de/sr/



