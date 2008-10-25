Message-ID: <4902F41E.5070306@s5r6.in-berlin.de>
Date: Sat, 25 Oct 2008 12:25:34 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Fwd: [Bug 11824] New: raw1394: possible deadlock if accessed by
	multithreaded app
References: <bug-11824-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-11824-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bugme-daemon@bugzilla.kernel.org

For the list to know,

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=11824
> 
>            Summary: raw1394: possible deadlock if accessed by multithreaded
>                     app
>            Product: Drivers
>            Version: 2.5
>      KernelVersion: 2.6.28-rc1
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: normal
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: stefan-r-bz@s5r6.in-berlin.de
> OtherBugsDependingO 11808
>              nThis:
>         Regression: 1
> 
> 
> Latest working kernel version: 2.6.27
> Earliest failing kernel version: 2.6.28-rc1
> 
> Reported by Johannes Weiner in http://lkml.org/lkml/2008/10/23/192:
> 
>   - raw1394_ioctl() locks fi->state_mutex, then calls copy_from/to_user()
>     which may lock mmap_sem due to page fault.
> 
>   - raw1394_mmap() is called with mmap_sem held, then locks fi->state_mutex.
> 
> fi->state_mutex was introduced while Big Kernel Lock usage was removed from
> raw1394 by
> http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commit;h=10963ea1bd966ba46a46178c4d6abcdf3c23538d
> 
> There are two related follow-up changes to raw1394:
> http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commit;h=ddfb908d3f905dbb5964d6fbf783e69c417eb13e
> http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commit;h=f22e52b89e036fd12b9374212da8b5d4a447bd1e
> 
> This bug is unlikely to hit because all raw1394 users (i.e. libraw1394 users)
> have been trained to use a file handle only in a single thread.  Before above
> mentioned commits, raw1394 would have corrupted its internal state anyway if
> accessed by multiple threads.  Nevertheless, it's a regression which I need to
> fix ASAP.

(It is possible to comment simultaneously on the list and in bugzilla by 
replying with Cc: bugme-daemon@bugzilla.kernel.org and keeping [Bug 
11823] in the subject.)


So far my ideas of a fix are:

   - Use mutex_trylock() in raw1394_mmap() [and possibly --- but not
     necessarily --- anywhere else where fi->state_mutex is taken],
     and exit with -EAGAIN if the mutex cannot be acquired.  A
     simultaneous raw1394_ioctl() would then become unstuck as soon
     as mmap() finished as failed.

   - Same effect as replacing all mutex_lock() by mutex_trylock():
     Access the state variables by atomic cmpxchg().  Every code site
     which needs to change the state or has a critical region during
     whose execution the state must not be changed will thus ensure
     exclusive control over the state or will fail with -EAGAIN.

Since multithreaded use of a raw1394 file descriptor was never working 
and never supported before, it should have little consequence whether 
fi->state and fi->iso_state related critical regions are serialized in a 
blocking or non-blocking fashion.
-- 
Stefan Richter
-=====-==--- =-=- ==--=
http://arcgraph.de/sr/



