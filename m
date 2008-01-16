Message-ID: <478DB72E.6090002@s5r6.in-berlin.de>
Date: Wed, 16 Jan 2008 08:50:06 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 9760] New: Firewire Card Not Detected by JuJu Stack.
References: <bug-9760-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-9760-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know:  Another report of the sort "fw-core can't read
the config ROM of a device".  If anybody wants to comment, please Cc
bugme-daemon@bugzilla.kernel.org and keep the Bug ID in the subject, or
use the web form.

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=9760
> 
>            Summary: Firewire Card Not Detected by JuJu Stack.
>            Product: Drivers
>            Version: 2.5
>      KernelVersion: 2.6.24-rc7
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: normal
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: joshland@gmail.com
> 
> 
> Latest working kernel version:
> Earliest failing kernel version:
> Distribution:
> Hardware Environment:
> Dual Quad Xeon, PCI-Express TI: TSB82AA2 (0c00: 104c:8025 (rev 01)), Maxtor
> OneTouch III external drives
> Software Environment:
> Gentoo, up to date.
> Problem Description:
> JuJu Stack appears to detect my card, but does not configure/operate it.It
> gives this message:
> [  112.508000] firewire_ohci: Added fw-ohci device 0000:0f:02.0, OHCI version 1.10
> [  113.004177] firewire_core: created new fw device fw0 (0 config rom retries, S800)
> [  144.038242] firewire_core: giving up on config rom for node id ffc0
> [  144.142736] firewire_core: giving up on config rom for node id ffc1
> 
> Steps to reproduce:
> Boot w/ old stack blacklisted, after boot up disks not detected.  Remove the
> JuJu modules, load ohci1394 and sbp2 - now devices are correctly detected.
> 
> 
> [  112.508000] firewire_ohci: Added fw-ohci device 0000:0f:02.0, OHCI version 1.10
> [  112.838704] eth1: Broadcom NetXtreme II BCM5708 1000Base-T (B2) PCI-X 64-bit 133MHz found at mem f8000000, IRQ 16, node addr 0019b9ed7670
> [  112.840981] net eth1_rename: device_rename: sysfs_create_symlink failed (-17)
> [  113.004177] firewire_core: created new fw device fw0 (0 config rom retries, S800)
> [  113.672681] net eth1: device_rename: sysfs_create_symlink failed (-17)
> [  113.672729] udev: renamed network interface eth0 to eth1
> [  113.692225] net eth0: device_rename: sysfs_create_symlink failed (-17)
> [  113.692276] udev: renamed network interface eth1_rename to eth0
> [  114.322997] Filesystem "dm-5": Disabling barriers, not supported by the underlying device
> [  114.706628] Filesystem "dm-3": Disabling barriers, not supported by the underlying device
> [  114.720217] XFS mounting filesystem dm-3
> [  114.795866] Ending clean XFS mount for filesystem: dm-3
> [  114.897802] Adding 42877444k swap on /dev/evms/swap0.  Priority:-1 extents:1 across:42877444k
> [  120.920862] bnx2: eth0: using MSI
> [  122.520834] bnx2: eth0 NIC Copper Link is Up, 100 Mbps full duplex
> [  144.038242] firewire_core: giving up on config rom for node id ffc0
> [  144.142736] firewire_core: giving up on config rom for node id ffc1

-- 
Stefan Richter
-=====-==--- ---= =----
http://arcgraph.de/sr/



