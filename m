Message-ID: <4ACA408F.1020902@s5r6.in-berlin.de>
Date: Mon, 05 Oct 2009 20:53:03 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Fwd: [Bug 14325] New: sbp2_scsi_abort causes stall in disk I/O
References: <bug-14325-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-14325-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know.

To comment on the list and in bugzilla, you can reply with
Cc: bugzilla-daemon@bugzilla.kernel.org and the subject left intact.

bugzilla-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=14325
> 
>                URL: https://bugs.launchpad.net/ubuntu/+source/pm-utils/+bu
>                     g/440338
>            Summary: sbp2_scsi_abort causes stall in disk I/O
>            Product: Drivers
>            Version: 2.5
>     Kernel Version: 2.6.31-11-generic #38-Ubuntu SMP Fri Oct 2 11:55:55
>                     UTC 2009 i686 GNU/Linux
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: normal
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: ejtttje@gmail.com
>         Regression: No
> 
> 
> Recently I had trouble with seemingly random stalls in video playback.  Tracked
> this back to I/O stall on the external firewire drive due to hdparm being
> queried (hdparm -i /dev/sdb) to see if an acpi script
> (/usr/lib/pm-utils/power.d/95hdparm-apm) can reset the APM policy for the
> drive.  (why they need to do this on a periodic basis instead of event-driven I
> don't know, I have already reported the bug to the script writers in pm-utils
> package: https://bugs.launchpad.net/ubuntu/+source/pm-utils/+bug/440338 )
> 
> But it occurs to me that the hdparm call maybe shouldn't stall access to the
> drive.  Perhaps there is something you can do about this... or maybe not...
> 
> When using the old sbp2 kernel module for access, I would get messages like
> this in /var/log/messages:
> Oct 1 23:13:42 ginger kernel: [260307.000180] ieee1394: sbp2: aborting sbp2 command
> Oct 1 23:13:42 ginger kernel: [260307.000213] sd 2:0:0:0: [sdb] CDB: ATA command pass through(16): 85 08 2e 00 00 00 00 00 00 00 00 00 00 40 a1 00
> Oct 1 23:13:42 ginger kernel: [260362.000084] ieee1394: sbp2: aborting sbp2 command
> Oct 1 23:13:42 ginger kernel: [260362.000103] sd 2:0:0:0: [sdb] CDB: ATA command pass through(16): 85 08 2e 00 00 00 00 00 00 00 00 00 00 40 ec 00
> Oct 1 23:13:42 ginger kernel: [260370.000194] ieee1394: sbp2: aborting sbp2 command
> Oct 1 23:13:42 ginger kernel: [260370.000221] sd 2:0:0:0: [sdb] CDB: ATA command pass through(16): 85 08 2e 00 00 00 00 00 00 00 00 00 00 40 a1 00
> 
> When using firewire-sbp2, the stall is significantly shorter, but still an
> issue during video playback.  Messages like the following are given:
> Oct  4 21:30:58 ginger kernel: [ 6129.000158] firewire_sbp2: fw1.0: sbp2_scsi_abort
> Oct  4 21:30:58 ginger kernel: [ 6183.000119] firewire_sbp2: fw1.0: sbp2_scsi_abort
> Oct  4 21:30:58 ginger kernel: [ 6191.000126] firewire_sbp2: fw1.0: sbp2_scsi_abort
> Oct  4 21:30:58 ginger kernel: [ 6246.000133] firewire_sbp2: fw1.0: sbp2_scsi_abort
> Oct  4 21:30:58 ginger kernel: [ 6254.000131] firewire_sbp2: fw1.0: sbp2_scsi_abort
> Oct  4 21:30:58 ginger kernel: [ 6296.552545] eth0: increased tx threshold, txcfg 0xd0f0100e.
> Oct  4 21:30:58 ginger kernel: [ 6309.000150] firewire_sbp2: fw1.0: sbp2_scsi_abort
> Oct  4 21:30:58 ginger kernel: [ 6317.000105] firewire_sbp2: fw1.0: sbp2_scsi_abort
> Oct  4 21:30:58 ginger kernel: [ 6624.000128] firewire_sbp2: fw1.0: sbp2_scsi_abort
> 
> Off topic: Ubuntu 9.10 is still set to default to the older drivers btw, took
> some digging to realize you have new drivers coming out and to give them a
> shot.  (Ubuntu does install both binaries)  Might suggest that they switch the
> default over?  Otherwise, let me know if there's any data integrity issues if I
> stick with the new driver for my drive!  Your site sounds like the new drivers
> are mature enough for usage, or at least to the point where it's no more buggy
> than the old drivers... thanks!
> 

-- 
Stefan Richter
-=====-==--= =-=- --=-=
http://arcgraph.de/sr/



