Message-ID: <47E4EC04.1090206@s5r6.in-berlin.de>
Date: Sat, 22 Mar 2008 12:22:44 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Fwd: [Bug 10307] New: fw-ohci: heavy traffic eventually fails, almost
	all interrupt event types off
References: <bug-10307-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-10307-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know,

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=10307
> 
>            Summary: fw-ohci: heavy traffic eventually fails, almost all
>                     interrupt event types off
>            Product: Drivers
>            Version: 2.5
>      KernelVersion: 2.6.25-rc5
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
> Latest working kernel version: ?
> Earliest failing kernel version: ?
> Hardware Environment: Sunix 1394b PCIe card with TSB82AA2 + XIO2000
> http://www.linux1394.org/view_device.php?id=1039
> Software Environment: 2.6.25-rc5 SMP PREEMPT i686, with several 2.6.26
> candidate patches
> 
>   - Connect 3 1394b disks (based on OXFW912 and OXUF924DSB).
>   - Do IO on all of them in parallel, e.g. diff --recursive ...
>   - After several hundreds of GBytes transferred, IO breaks down,
>     SCSI devices are taken offline.
> 
> No IO is possible anymore.  No plugging out or in of devices are recognized
> anymore.  No interrupts except for cycle64Seconds are received anymore,
> according to debug printks in fw-ohci.c and according to the counter in
> /proc/interrupts.   When another PC is plugged in and this tries to read the
> dead card's bus info block (to be handled by the physical response unit of the
> dead card), these read requests fail with evt_missing_ack.
> 
> It is not yet clear whether this is a driver bug or a card erratum.  I need to
> do the same test with ohci1394 + sbp2 instead of firewire-ohci + firewire-sbp2.
>  Note the similarities to bug 7569 (2.6.18, Host disappears on 1394 bus reset).
> 
> I did not observe this bug yet when I accessed only one disk at a time.
> 
> 

If you want to comment both on the list and in bugzilla, add Cc: 
bugme-daemon@bugzilla.kernel.org and keep the [Bug ...] in the subject.
-- 
Stefan Richter
-=====-==--- --== =-==-
http://arcgraph.de/sr/



