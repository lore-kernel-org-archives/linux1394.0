Message-ID: <4ACE1FE1.4040204@s5r6.in-berlin.de>
Date: Thu, 08 Oct 2009 19:22:41 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 14325] New: sbp2_scsi_abort causes stall in disk I/O
References: <bug-14325-4803@http.bugzilla.kernel.org/>
	<4ACA408F.1020902@s5r6.in-berlin.de>
In-Reply-To: <4ACA408F.1020902@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bugzilla-daemon@bugzilla.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

> Recently I had trouble with seemingly random stalls in video playback.  Tracked
> this back to I/O stall on the external firewire drive due to hdparm being
> queried (hdparm -i /dev/sdb)
[...]
> Oct 1 23:13:42 ginger kernel: [260307.000180] ieee1394: sbp2: aborting sbp2 command
> Oct 1 23:13:42 ginger kernel: [260307.000213] sd 2:0:0:0: [sdb] CDB: ATA command pass through(16): 85 08 2e 00 00 00 00 00 00 00 00 00 00 40 a1 00

The bug title mistakes cause and effect.  The PC sends a command to the
device, the device doesn't finish it before a time-out decided by the
higher SCSI levels, and the SCSI core instructs sbp2 to abort the command.

The causes are:

(1.) hdparm generates a command which the device doesn't support.  I
don't know whether hdparm checks whether commands are supported, and if
so, if the device mistakenly indicates support for it.  What is logged
in dmesg when the device is plugged in and discovered by sbp2 and the
SCSI stack (i.e. the inquiry response)?

(2.) When a device receives a command which it doesn't implement, it
should immediately return respective error status.  Your device however
simply does nothing, hence the client has to wait idly until timeout.

The latter bug of the device might perhaps be mitigated if the sbp2 or
firewire-sbp2 driver allowed to issue several commands in parallel.  The
sbp2 driver actually implements this but in a buggy way.  You can try it
by means of the module parameter serialize_io=0.  This may do more harm
than good though because sbp2 is not stable in this mode (bug 1872) and
because the device could be confused even more if the unsupported
command overlaps transactions of supported commands.

(The RFE to add an equivalent of serialize_io=0 of sbp2 to
firewire-sbp2, but without the bugs of sbp2, is logged at
http://ieee1394.wiki.kernel.org/index.php/To_Do#firewire-sbp2.)

> Ubuntu 9.10 is still set to default to the older drivers btw, took
> some digging to realize you have new drivers coming out and to give them a
> shot.  (Ubuntu does install both binaries)

Isn't 9.10 the first Ubuntu release which provides the new drivers?

> Might suggest that they switch the default over?

I recommend to do so (after perusal of
http://ieee1394.wiki.kernel.org/index.php/Juju_Migration).  As far as I
can tell, the new drivers are ready for the mainstream, and they should
be especially attractive to Ubuntu because they eliminate the user
permissions problem of /dev/raw1394.

> Otherwise, let me know if there's any data integrity issues if I
> stick with the new driver for my drive!

There are none; SBP-2 support belongs to the most mature features of the
new stack.  To my knowledge, it is actually more robust than SBP-2
support in the old stack.
-- 
Stefan Richter
-=====-==--= =-=- -=---
http://arcgraph.de/sr/



