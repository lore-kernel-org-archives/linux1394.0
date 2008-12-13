Message-ID: <4943BB12.6010902@s5r6.in-berlin.de>
Date: Sat, 13 Dec 2008 14:39:30 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 12214] New: firewire-ohci: AR handler incorrect for 4kB
	sized packets
References: <bug-12214-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-12214-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know.

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=12214
> 
>            Summary: firewire-ohci: AR handler incorrect for 4kB sized
>                     packets
>            Product: Drivers
>            Version: 2.5
>      KernelVersion: all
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
> When I looked at it in March, the AR handler did not handle large packets
> entirely correctly.  I didn't verify again right now but the problem is
> presumably still there.
> http://marc.info/?l=linux1394-devel&m=120660462821255
> 
> 


-- 
Stefan Richter
-=====-==--- ==-- -==-=
http://arcgraph.de/sr/



