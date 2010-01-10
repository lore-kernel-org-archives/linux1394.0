Message-ID: <4B49CC72.70605@s5r6.in-berlin.de>
Date: Sun, 10 Jan 2010 13:47:46 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 14981] Kernel 2.6.32 defeats external FireWire disk power
	management
References: <bug-14981-4803@http.bugzilla.kernel.org/>
	<201001070152.o071qWMw016983@demeter.kernel.org>
In-Reply-To: <201001070152.o071qWMw016983@demeter.kernel.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bugzilla-daemon@bugzilla.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

bugzilla-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=14981
> 
> --- Comment #12 from Timothy Miller <theosib@gmail.com>  2010-01-07 01:51:58 ---
> Since my last report, I just left the disk idle with debugging on.  The volume
> is mounted, but no accesses are being performed.  Since then, I've found this
> appear in the logs:
> 
> Jan  6 03:10:52 compute0 kernel: firewire_ohci: AT spd 2 tl 20, ffc1 -> ffc0, ack_pending , BW req, fffff0100008 8,0
> Jan  6 03:10:52 compute0 kernel: firewire_ohci: AR spd 2 tl 20, ffc0 -> ffc1, ack_complete, W resp
> Jan  6 03:10:52 compute0 kernel: firewire_ohci: AR spd 2 tl 20, ffc0 -> ffc1, ack_complete, BW req, 000100000000 10,0
> Jan  6 03:10:52 compute0 kernel: firewire_ohci: AT spd 2 tl 21, ffc1 -> ffc0, ack_pending , BW req, fffff0100008 8,0
> Jan  6 03:10:52 compute0 kernel: firewire_ohci: AR spd 2 tl 21, ffc0 -> ffc1, ack_complete, W resp
> Jan  6 03:10:58 compute0 kernel: firewire_ohci: AR spd 2 tl 28, ffc0 -> ffc1, ack_complete, BW req, 000100000000 8,0
[...]
> Jan  6 03:10:58 compute0 kernel: firewire_ohci: AT spd 2 tl 24, ffc1 -> ffc0, ack_pending , BW req, fffff0100008 8,0
> Jan  6 03:10:58 compute0 kernel: firewire_ohci: AR spd 2 tl 24, ffc0 -> ffc1, ack_complete, W resp
> Jan  6 03:10:58 compute0 kernel: firewire_ohci: AR spd 2 tl 10, ffc0 -> ffc1, ack_complete, BW req, 000100000000 8,0
> Jan  6 03:11:31 compute0 kernel: firewire_ohci: AT spd 2 tl 25, ffc1 -> ffc0, ack_pending , BW req, fffff0100008 8,0
> Jan  6 03:11:31 compute0 kernel: firewire_ohci: AR spd 2 tl 25, ffc0 -> ffc1, ack_complete, W resp
> Jan  6 03:11:31 compute0 kernel: firewire_ohci: AR spd 2 tl 1a, ffc0 -> ffc1, ack_complete, BW req, 000100000000 8,0
> Jan  6 03:11:31 compute0 kernel: firewire_ohci: AT spd 2 tl 26, ffc1 -> ffc0, ack_pending , BW req, fffff0100008 8,0
> Jan  6 03:11:31 compute0 kernel: firewire_ohci: AR spd 2 tl 26, ffc0 -> ffc1, ack_complete, W resp
> Jan  6 03:11:31 compute0 kernel: firewire_ohci: AR spd 2 tl 04, ffc0 -> ffc1, ack_complete, BW req, 000100000000 8,0
> 
> Tell you anything?

This is the part of FireWire traffic which is associated with SCSI
requests and involves CPU interrupts.  (Host ffc1 writes a notification
about a new SCSI request to ffc0.fffff0100008, target performs all
required remote DMA to fetch the command and transfer data without CPU
interrupts, finally target ffc0 writes completion status to
ffc1.000100000000.  I.e. three consecutive log lines belong to one SCSI
transaction.  Actual FireWire addresses may vary from session to
session.  Some targets handle the notification in a way that a
transaction causes only two instead of three interrupts.)

So this means that there was some regular I/O going on after 03 o'clock.
The timestamps show that the 1st command was completed in under a
second, the next one took six seconds (perhaps because this one required
the target to switch on the motor and spin up the disk), then a few more
requests followed, then the host left the disk alone for 93 seconds,
then issued another two SCSI requests.

Now, the question is what caused those requests.  This is most probably
a userland issue rather than a kernel issue, and it is obviously not a
FireWire driver issue.  The first place to look at is the crontab.

So, there are two problems:
  - Disk does not automatically spin down (if, and only if, attached via
    FireWire and on Linux and filesystem is mounted).  Can only be a
    firmware bug, but if we knew more about it, a workaround might be
    possible.
  - Disk is woken up when no access was supposed to happen.  Surely a
    userland issue.
(The autospindown script which Bill posted works around problem 1 and
somewhat mitigates problem 2.)
-- 
Stefan Richter
-=====-==-=- ---= -=-=-
http://arcgraph.de/sr/



