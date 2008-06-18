Message-ID: <485974E3.1070508@s5r6.in-berlin.de>
Date: Wed, 18 Jun 2008 22:49:39 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: [Bug 10935] New: fw-ohci: ALi M52xx unsupported
References: <bug-10935-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-10935-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know.

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=10935
> 
>            Summary: fw-ohci: ALi M52xx unsupported
>            Product: Drivers
>            Version: 2.5
>      KernelVersion: 2.6.22 and later
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: normal
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: stefan-r-bz@s5r6.in-berlin.de
> 
> 
> Tested with 2.6.26-rc6 and firewire patches du jour,
> Belkin F50508 PCI card with ALi M5271 OHCI 1.1 controller:
> 
> fw-ohci gets the first self ID complete IRQ event with a valid self ID buffer. 
> After that, no further IRQ events except for cycle64Seconds are received
> anymore. I.e. no further self ID receive interrupts when something is plugged
> in or out, no AT-req interrupts when a phy packet or a read request packet is
> sent.
> 
> "modprobe firewire-ohci debug=-1", which also unmasks bus reset IRQ events,
> causes an endless stream of bus reset IRQ events to be logged.
> 
> The very same card works OK with ohci1394.  Tested with a HDD + sbp2 and with a
> miniDV camcorder + raw1394/kino.
> 
> 


-- 
Stefan Richter
-=====-==--- -==- =--=-
http://arcgraph.de/sr/



