Message-ID: <499AF646.2010804@s5r6.in-berlin.de>
Date: Tue, 17 Feb 2009 18:39:18 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 12725] New: login into firewire disk fails with 64K PAGE_SIZE
	kernel on ppc64
References: <bug-12725-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-12725-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know.

To comment on the list and at bugzilla, keep the [Bug ...] in the
subject and add Cc: bugme-daemon@bugzilla.kernel.org

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=12725
> 
>            Summary: login into firewire disk fails with 64K PAGE_SIZE kernel
>                     on ppc64
>            Product: Drivers
>            Version: 2.5
>      KernelVersion: 2.6.29-rc5
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: normal
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: olaf@aepfle.de
> 
> 
> Distribution: openSuSE 11.1-ppc
> Hardware Environment: PowerMac
> Problem Description:
> spb2 fails to login into a Maxtor OneTouch with Error logging into target on an
> Apple PowerMac G5.
> 
> works with 4K PAGE_SIZE test kernel.
> fails with 64K PAGE_SIZE kernel.
> 
> ohci1394 0001:03:0e.0: enabling device (0000 -> 0002)
> ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[40]  MMIO=[80200000-802007ff] 
> Max Packet=[4096]  IR/IT contexts=[8/8]
> ieee1394: Host added: ID:BUS[0-00:1023]  GUID[000a95fffebab0e8]
> ieee1394: Error parsing configrom for node 0-00:1023
> ieee1394: Node changed: 0-00:1023 -> 0-01:1023
> 
> 
> ...
> motherboard     : PowerMac7,2 MacRISC4 Power Macintosh
> detected as     : 336 (PowerMac G5)
> 
> tested with SLES11 kernel, and with kernel-vanilla 2.6.27 and 2.6.29-rc5
> ftp://ftp.suse.com/pub/projects/kernel/kotd/SLE11_BRANCH/ppc64/
> 
> 


-- 
Stefan Richter
-=====-==--= --=- =---=
http://arcgraph.de/sr/



