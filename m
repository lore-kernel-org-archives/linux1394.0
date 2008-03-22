Message-ID: <47E4EBFB.1000202@s5r6.in-berlin.de>
Date: Sat, 22 Mar 2008 12:22:35 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Fwd: [Bug 10306] New: eth1394 stops, keyboard hangs
References: <bug-10306-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-10306-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know,

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=10306
> 
>            Summary: eth1394 stops, keyboard hangs
>            Product: Drivers
>            Version: 2.5
>      KernelVersion: 2.6.22 - 2.6.25-rc
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: normal
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: stefan-r-bz@s5r6.in-berlin.de
>         ReportedBy: stefan-r-bz@s5r6.in-berlin.de
>         Regression: 1
> 
> 
> Latest working kernel version: 2.6.21 (had other eth1394 bugs)
> Earliest failing kernel version: 2.6.22
> Software Environment: uniprocessor PREEMPT_NONE kernel
> 
>   - tlabel consumer eth1394 (IPv4 over FireWire) grabs lots of tlabels
>     in soft IRQ context.
>   - tlabel recycler khpsbpkt (a kthread of ieee1394) sleeps even though
>     it could start putting tlabels back into the pool.
>   - eth1394 can't get tlabels anymore, stops the transmit queue,
>     schedules a workqueue job.
>   - eth1394's workqueue job (run by the events kthread) tries to acquire
>     a tlabel.  It does so in non-atomic context and hence sleeps in
>     hpsb_get_tlabel() until the tlabel pool is nonempty again.  It would
>     then wake up the eth1394 transmit queue again.
>   - Normally, khpsbpkt would have been woken up by now and would have
>     released a lot of now unused tlabels back into the pool again.
>     However, on UP preempt_none kernels, khpsbpkt continues to sleep.
>     (The 1394 stack's lower level runing in IRQ context or perhaps
>     tasklet context wakes up khpsbpkt.)
>   - Since it doesn't get a tlabel, eth1394's workqueue jobs sleeps
>     forever as well.
> 
> Result is that all other tasks of the shared workqueue can't be serviced,
> notably the keyboard is stuck, and that the eth1394 connection breaks down.
> 
> CONFIG_PREEMPT=y avoids the problem.
> 
> Reported by andrey.aleksandrovich at googlemail
> http://thread.gmane.org/gmane.linux.kernel.firewire.user/3144
> "eth1394, Connection between PC and Laptop disrupts"
> 
> Caused by:
> http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commit;h=7a97bc03e089d1a75dc533f0fe69ec8dac672916
> "ieee1394: eth1394: handle tlabel exhaustion"
> 
> 

If you want to comment both on the list and in bugzilla, add Cc: 
bugme-daemon@bugzilla.kernel.org and keep the [Bug ...] in the subject.
-- 
Stefan Richter
-=====-==--- --== =-==-
http://arcgraph.de/sr/



