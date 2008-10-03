Message-ID: <48E6208D.1020301@s5r6.in-berlin.de>
Date: Fri, 03 Oct 2008 15:39:25 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 11690] New: ohci-1394 makes the kernel hang while booting
References: <bug-11690-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-11690-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know.

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=11690
> 
>            Summary: ohci-1394 makes the kernel hang while booting
>            Product: Drivers
>            Version: 2.5
>      KernelVersion: 2.6.26.5
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: blocking
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: r0rschach@lavabit.com
>                 CC: r0rschach@lavabit.com
> 
> 
> Latest known working kernel version: 2.6.24-19
> Earliest known failing kernel version: 2.6.26.5
> Distribution: Ubuntu Hardy Heron
> Hardware Environment: Toshiba Satellite A100-773
> 
> Problem Description: I tried to compile the newest kernel. But the kernel hangs
> while booting with the following message:
> 
> [       9.248281] ohci 1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[17]
> MMIO=[f8a06000-f8a067ff] Max Packet=[2048] IR/IT contexts=[4/8]
> 
> 
> In the kernel config just "OHCI-1394 controllers" and "OHCI HCD support" are
> activated (as modules). The same configuration works with 2.6.24-19 kernel!


-- 
Stefan Richter
-=====-==--- =-=- ---==
http://arcgraph.de/sr/



