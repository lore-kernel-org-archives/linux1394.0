Message-ID: <4B41A141.4040104@s5r6.in-berlin.de>
Date: Mon, 04 Jan 2010 09:05:21 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 14981] New: Kernel 2.6.32 defeats external FireWire disk
	power management
References: <bug-14981-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-14981-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know.  If you want to comment here and at bugzilla, add
Cc: bugzilla-daemon@bugzilla.kernel.org and keep the bug number in the
subject.

bugzilla-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=14981
> 
>            Summary: Kernel 2.6.32 defeats external FireWire disk power
>                     management
>            Product: Drivers
>            Version: 2.5
>     Kernel Version: 2.6.32
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: high
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: theosib@gmail.com
>         Regression: No
> 
> 
> I have a 500GB Western Digital MyBook external Firewire hard drive.  This
> drive's on-board controller has a power management feature that will spin down
> the disk if it is idle for 10 minutes and spin it up again on demand.  
> 
> - If I connect this drive via Firewire to either a Mac or a Windows PC (and
> mount it), and I don't access files on that volume for 10 minutes, the drive
> will spin down appropriately.  Note that I can tell that on the Mac, the volume
> is NOT being unmounted, yet it still spins down.  Thus, the problem is not with
> the drive but something the host is doing.
> - If I connect it to my Gentoo Linux (2.6.32-gentoo-r1) box and DON'T mount the
> volume, it will spin down after 10 minutes.  I'm guessing that at this point,
> nothing has the device open; it's merely recognized.
> - If I mount it under Linux but do not otherwise access any files on the volume
> (no reads or writes besides what's necessary to mount it), it NEVER spins down.
>  From this, I infer that either something firewire-related or
> filesystem-related is at fault.
> - If I connect it to the Linux but via USB instead, mount it, access it, and
> then leave it alone for 10 minutes, the drive will spin down properly.  Thus,
> the problem isn't with ext3.
> 
> Other info:
> - I'm running Linux kernel 2.6.32-gentoo-r1, Gentoo genkernel.
> - No desktop environment is running, doing accesses behind my back.
> - While there are processes that access the internal disks, nothing is pointed
> at the external drive, so nothing should access it.  And things like updatedb
> only run once per day on cron.
> - The format is ext3 with ordered journaling, but since I'm not writing to the
> disk, the journal manager should have nothing to do. 
> - Besides, the drive has an activity light that blinks when it's being accessed
> even the tiniest bit, and I never see it blink.
> - There appears to be no way via Firewire to affect the drive's power
> management.  According to my research, this is all in the drive's internal
> Firewire-to-SATA controller.  No host involvement is required (or allowed) to
> cause the disk to spin down.
> 
> I have run "lm-profiler" that spends 600 seconds looking for disk access to any
> drive.  It found only two processes with disk activity during that time.  The
> first is "md3_raid1", which only applies to the internal RAID1 array.  The
> other is "flush-9:3".  This appears to be a kernel thread, but I cannot find
> out what it does.  This is what I find when I grep the process table:
> 
> root     18222     2  0 Dec30 ?        00:00:30 [flush-9:3]
> 
> I've used lsof and fuser to look to see if any process has either the device
> node or the mounted volume.  I find nothing.
> 
> I think I've ruled out any user process being responsible for this.  Nothing is
> doing any reads or writes to the drive.  Additionally, since the drive works
> fine under Windows and MacOS, it's not the drive.  And since it works fine
> using USB, it's not the filesystem layer.  So the only thing I can conceive of
> is that the kernel firewire driver is performing some OTHER (non read/write)
> access to the drive that is keeping the controller from powering down the disk.
>  (Or it's doing nothing but continually rereading some small bit of data cached
> in the controller, although I'd expect that to make the activity light blink.)
> 
> Linux appears to have a bug that prevents Firewire drives (or this one anyhow)
> from performing power management.  This is a major problem that has the
> potential to shorten the lifespan of the drive.  I'm using this external drive
> for periodic backups, so I expect it to only be active during the backup
> process, which is why I got an external drive with power management. 
> Unfortunately, as far as I can tell, the Linux kernel is doing something
> actively to defeat it.
> 
> This bug report is basically a repeat of what I posted here:
> http://bugs.gentoo.org/show_bug.cgi?id=299168
> 

-------------

> --- Comment #1 from Timothy Miller <theosib@gmail.com>  2010-01-03 18:27:40 ---
> BTW, I just want to make it clear that I've done a lot of research on this. 
> Lots of people have reported problems with external drives not spinning down. 
> But most of these seem to be cases where the external drive contains the root
> partition.  In that case, it's important to make sure of certain things like
> setting noatime, configuring cron, and a variety of other things that prevent
> user (daemon) processes from accessing the disk.  In my case, the drive is a
> just an external drive with data files on it, mounted on a mount point of my
> choosing.  There's literally no system activity to the disk, demonstrated by
> the fact that it spins down fine when connected via USB (and it gets the same
> device node and mount point when I use USB, so the conditions are the same).
> 

-- 
Stefan Richter
-=====-==-=- ---= --=--
http://arcgraph.de/sr/



