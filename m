Message-ID: <4C652820.70001@s5r6.in-berlin.de>
Date: Fri, 13 Aug 2010 13:10:24 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 16577] New: Firewire drive throughput slow, hangs,
	sbp2_scsi_aborts
References: <bug-16577-4803@https.bugzilla.kernel.org/>
In-Reply-To: <bug-16577-4803@https.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know.  To respond on list and on the bug tracker, add
Cc: bugzilla-daemon@bugzilla.kernel.org and keep the bug number in the
subject.

bugzilla-daemon@bugzilla.kernel.org wrote:
> https://bugzilla.kernel.org/show_bug.cgi?id=16577
> 
>            Summary: Firewire drive throughput slow, hangs,
>                     sbp2_scsi_aborts
>            Product: Drivers
>            Version: 2.5
>     Kernel Version: 2.6.34-020634
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: normal
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: bt@lawngnome.org
>         Regression: No
> 
> 
> Created an attachment (id=27424)
>  --> (https://bugzilla.kernel.org/attachment.cgi?id=27424)
> dmesg output  ("Device offlined" when I removed expresscard)
> 
> Hardware:
>   Lenovo x201
>   LaCie fw800 Expresscard/34
>   LaCie fw800 Rugged Drive
> 
> Software:
>   linux-image-2.6.34-020634-generic 
>     from http://kernel.ubuntu.com/~kernel-ppa/mainline/
>   New firewire stack (modules firewire_sbp2, etc.)
> 
> Upon attaching the drive, it mounts fine immediately.  When copying files from
> internal drive to the fw drive, something like rsync --progress -a, it starts
> out at 80+ MB/s.  Very good.
> 
> It degrades in about 30s-1min to 20MB/s, then 1MB/s.  It freezes/restarts. 
> Sometimes it seems to freeze the whole drive system, because GUI elements start
> to hang.  (Or perhaps they're just poking at the mounted fw disk...)
> 
> Attaching another (mounted, unused) drive to the chain accelerates the slowdown
> and resets.
> 
> Eventually      sbp2_scsi_aborts     start to appear in dmesg.   Sometimes the
> disk freezes entirely -- yanking the expresscard is the only option at this
> point.
> 
> Ubuntu had an earlier bug (Launchpad #548513) where APM scripts were attempting
> to hdparm -i on firewire drives, causing hangs.  This script was fixed and this
> release of Ubuntu no longer pokes at firewire drives.
> 
> Attaching some logs, please advise what else to provide.
> 

> --- Comment #1 from bt@lawngnome.org  2010-08-13 02:31:35 ---
> Created an attachment (id=27425)
>  --> (https://bugzilla.kernel.org/attachment.cgi?id=27425)
> lspci -vnvn output

> --- Comment #2 from bt@lawngnome.org  2010-08-13 02:32:10 ---
> Created an attachment (id=27426)
>  --> (https://bugzilla.kernel.org/attachment.cgi?id=27426)
> lsscsi output

> --- Comment #3 from bt@lawngnome.org  2010-08-13 02:32:49 ---
> Created an attachment (id=27427)
>  --> (https://bugzilla.kernel.org/attachment.cgi?id=27427)
> sg_sat_identify --len 12 /dev/sdb    output

> --- Comment #4 from bt@lawngnome.org  2010-08-13 02:33:40 ---
> Created an attachment (id=27428)
>  --> (https://bugzilla.kernel.org/attachment.cgi?id=27428)
> contents of /proc/version

-- 
Stefan Richter
-=====-==-=- =--- -==-=
http://arcgraph.de/sr/



