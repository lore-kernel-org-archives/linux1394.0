Message-ID: <49A11A51.9010601@s5r6.in-berlin.de>
Date: Sun, 22 Feb 2009 10:26:41 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 12750] New: ieee1394: hang at module removal
References: <bug-12750-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-12750-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know.  If you want to comment on list and on bugzilla as
well, Cc: bugme-daemon@bugzilla.kernel.org in your reply.

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=12750
> 
>            Summary: ieee1394: hang at module removal
>            Product: Drivers
>            Version: 2.5
>      KernelVersion: 2.6.29-rc5 + few 1394 updates
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: normal
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: stefan-r-bz@s5r6.in-berlin.de
> OtherBugsDependingO 10046
>              nThis:
> 
> 
> Latest working kernel version: unknown
> Earliest failing kernel version: unknown
> Hardware Environment: SMP
> 
> "modprobe -r video1394" hangs.  "ps" and /proc show that the khpsbpkt kernel
> thread (which is responsible to finish transactions) was already removed, while
> the knodemgrd kernel thread hangs in hpsb_send_packet_and_wait().  modprobe
> hangs waiting for knodemgrd to be killed.
> 
> I.e. the problem is that khpsbpkt was terminated before all transactions were
> finished or that a new transaction was started after khpsbpkt was terminated.
> 
> 
> 
> stefan-r-bz@s5r6.in-berlin.de changed:
> 
>            What    |Removed                     |Added
> ----------------------------------------------------------------------------
>              Status|NEW                         |REJECTED
>          Resolution|                            |WILL_NOT_FIX
> 
> 
> 
> 
> ------- Comment #1 from stefan-r-bz@s5r6.in-berlin.de  2009-02-22 01:18 -------
> The newer alternative drivers/firewire/ stack did not exhibit any module
> removal deadlocks anymore lately.


-- 
Stefan Richter
-=====-==--= --=- =-==-
http://arcgraph.de/sr/



