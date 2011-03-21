Date: Mon, 21 Mar 2011 14:32:03 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Bug 31572] New: firewire crash at boot
Message-ID: <20110321143203.0fb19bee@stein>
In-Reply-To: <bug-31572-4803@https.bugzilla.kernel.org/>
References: <bug-31572-4803@https.bugzilla.kernel.org/>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know.

On Mar 21 bugzilla-daemon@bugzilla.kernel.org wrote:
> https://bugzilla.kernel.org/show_bug.cgi?id=31572
> 
>            Summary: firewire crash at boot
>            Product: Drivers
>            Version: 2.5
>     Kernel Version: 2.6.38-rc2
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: normal
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: goldenfish@linuxsoft.cz
>         Regression: No
> 
> 
> Created an attachment (id=51502)
>  --> (https://bugzilla.kernel.org/attachment.cgi?id=51502)
> photo of oops
> 
> Computer crash randomly at boot with one flashdisk or usb cdrom connected.
> Tested with kernel 2.6.38-rc2 and 2.6.38.
> 
> Computer: AMD Phenom x6, M4A88TD-V EVO/USB3 motherboard, 8GB RAM.
> 
> lspci:
> 
> 00:00.0 Host bridge: Advanced Micro Devices [AMD] RS880 Host Bridge
> 00:01.0 PCI bridge: ASUSTeK Computer Inc. RS880 PCI to PCI bridge (int gfx)
> 00:09.0 PCI bridge: Advanced Micro Devices [AMD] RS780/RS880 PCI to PCI bridge
> (PCIE port 4)
> 00:0a.0 PCI bridge: Advanced Micro Devices [AMD] RS780/RS880 PCI to PCI bridge
> (PCIE port 5)
> 00:11.0 SATA controller: ATI Technologies Inc SB700/SB800 SATA Controller [IDE
> mode] (rev 40)
> 00:12.0 USB Controller: ATI Technologies Inc SB700/SB800 USB OHCI0 Controller
> 00:12.2 USB Controller: ATI Technologies Inc SB700/SB800 USB EHCI Controller
> 00:13.0 USB Controller: ATI Technologies Inc SB700/SB800 USB OHCI0 Controller
> 00:13.2 USB Controller: ATI Technologies Inc SB700/SB800 USB EHCI Controller
> 00:14.0 SMBus: ATI Technologies Inc SBx00 SMBus Controller (rev 42)
> 00:14.1 IDE interface: ATI Technologies Inc SB700/SB800 IDE Controller (rev 40)
> 00:14.2 Audio device: ATI Technologies Inc SBx00 Azalia (Intel HDA) (rev 40)
> 00:14.3 ISA bridge: ATI Technologies Inc SB700/SB800 LPC host controller (rev
> 40)
> 00:14.4 PCI bridge: ATI Technologies Inc SBx00 PCI to PCI Bridge (rev 40)
> 00:14.5 USB Controller: ATI Technologies Inc SB700/SB800 USB OHCI2 Controller
> 00:15.0 PCI bridge: ATI Technologies Inc Device 43a0
> 00:15.1 PCI bridge: ATI Technologies Inc Device 43a1
> 00:16.0 USB Controller: ATI Technologies Inc SB700/SB800 USB OHCI0 Controller
> 00:16.2 USB Controller: ATI Technologies Inc SB700/SB800 USB EHCI Controller
> 00:18.0 Host bridge: Advanced Micro Devices [AMD] Family 10h Processor
> HyperTransport Configuration
> 00:18.1 Host bridge: Advanced Micro Devices [AMD] Family 10h Processor Address
> Map
> 00:18.2 Host bridge: Advanced Micro Devices [AMD] Family 10h Processor DRAM
> Controller
> 00:18.3 Host bridge: Advanced Micro Devices [AMD] Family 10h Processor
> Miscellaneous Control
> 00:18.4 Host bridge: Advanced Micro Devices [AMD] Family 10h Processor Link
> Control
> 01:05.0 VGA compatible controller: ATI Technologies Inc RS880 [Radeon HD 4250]
> 01:05.1 Audio device: ATI Technologies Inc RS880 Audio Device [Radeon HD 4200]
> 02:00.0 FireWire (IEEE 1394): VIA Technologies, Inc. VT6315 Series Firewire
> Controller
> 02:00.1 IDE interface: VIA Technologies, Inc. VT6415 PATA IDE Host Controller
> (rev a0)
> 03:00.0 USB Controller: NEC Corporation uPD720200 USB 3.0 Host Controller (rev
> 03)
> 06:00.0 Ethernet controller: Realtek Semiconductor Co., Ltd. RTL8111/8168B PCI
> Express Gigabit Ethernet controller (rev 06)
> 

-- 
Stefan Richter
-=====-==-== --== =-=-=
http://arcgraph.de/sr/



