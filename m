Message-ID: <478D49F6.6000201@s5r6.in-berlin.de>
Date: Wed, 16 Jan 2008 01:04:06 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: current fw-sbp2 stability
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Here is something which I started to write up as a bugzilla comment.
It then turned out to be more of a meta bug list, hence I post it here
at the list instead.

There are a few reports about kernel oopses or panics with fw-sbp2
lately.  I didn't notice any of those myself yet, except perhaps during
driver hacking sessions during which I couldn't be entirely sure if it
wasn't just me messing something up.  But I haven't systematically
tested all of my SBP-2 devices lately, so I may have missed something
during the last updates.

I am so far aware of the following troubles with SBP-2 over Juju.

Problems I can reproduce in one way or another by mself:

  - The two differently quirky devices mentioned in
    https://bugzilla.redhat.com/show_bug.cgi?id=428554#c11 aren't
    handled better than by other stacks.

  - fw-sbp2 can't login to a very old CD-R/W of mine (when I tested
    last time).

  - fw-sbp2 doesn't overcome bus resets as well as sbp2 does.
    For me, that means a certain danger of connection loss (offlined
    SCSI device).  For somebody else it means definite connection loss
    if something got plugged in during I/O,
    http://bugzilla.kernel.org/show_bug.cgi?id=9734
    Perhaps I can easily reproduce that reporter's conditions, I
    simply haven't tried yet.

  - not directly SBP-2 related:  fw-core doesn't handle node updates
    correctly, https://bugzilla.redhat.com/show_bug.cgi?id=243210

  - When an Apple PC boots from a FireWire disk, the OpenFirmware is
    already logged in but does apparently not log out after it loaded
    the kernel image.  When then the fw-sbp2 logs in, the target may
    deny access.  Has been observed with Momobay CX-1; other firmwares
    are more forgiving.  The old stack is in principle affected too but
    overcomes it by sheer luck due to different timing or so.  Although
    I don't boot from FireWire, I can reproduce this trivially by
    manipulating fw-sbp2 to not log out on module unload.

Problems which I can't reproduce myself yet:

  - panic in handle_at_packet,
    http://bugzilla.kernel.org/show_bug.cgi?id=9617

  - panic in sbp2_cancel_orbs,
    https://bugzilla.redhat.com/show_bug.cgi?id=428554

  - panic in bus reset tasklet context,
    https://bugzilla.redhat.com/show_bug.cgi?id=391701

  - unidentified panic when hot-disconnecting the IDE side of a bridge:
    https://bugzilla.redhat.com/show_bug.cgi?id=242254

  - not directly SBP-2 related:  fw-core unable to read the config
    ROM: https://bugzilla.redhat.com/show_bug.cgi?id=238606 (see later
    comments from Will Woods).  I got a similar report about a FireWire
    scanner.

Did I forget anything?

It's quite a list after all.  My overall impression of fw-sbp2 is more
positive though, and I use it more frequently than sbp2 these days.
What affects my setup most is the bus reset survival problem.
-- 
Stefan Richter
-=====-==--- ---= =----
http://arcgraph.de/sr/



