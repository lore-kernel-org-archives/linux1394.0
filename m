Message-ID: <4902E80B.7090805@s5r6.in-berlin.de>
Date: Sat, 25 Oct 2008 11:34:03 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Fwd: [Bug 11823] New: dv1394: possible deadlock if accessed by
	multithreaded app
References: <bug-11823-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-11823-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know,

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=11823
> 
>            Summary: dv1394: possible deadlock if accessed by multithreaded
>                     app
>            Product: Drivers
>            Version: 2.5
>      KernelVersion: all
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: low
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
> 
> Reported by Johannes Weiner in http://lkml.org/lkml/2008/10/23/192:
> 
>   - dv1394_write() locks video->mtx, then calls copy_from_user() which
>     may lock mmap_sem if a page fault occurs.
> 
>   - dv1394_mmap() is called with mmap_sem held, then locks video->mtx.

Right after opening it, I have closed this bug as "rejected, won't fix". 
It's still visible through the open bug 
http://bugzilla.kernel.org/show_bug.cgi?id=10046 though (meta bug: 
drivers/ieee1394 issues which are unlikely to be worked on anymore due 
to migration to drivers/firewire).

(It is possible to comment simultaneously on the list and in bugzilla by 
replying with Cc: bugme-daemon@bugzilla.kernel.org and keeping [Bug 
11823] in the subject.)
-- 
Stefan Richter
-=====-==--- =-=- ==--=
http://arcgraph.de/sr/



