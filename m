From: Peter Hurley <peter@hurleysoftware.com>
Subject: [RFC] Separate bus reset handling from self id
Date: Thu, 20 Mar 2014 23:42:32 -0400
Message-Id: <1395373353-6345-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>

Currently, all the software requirements which must occur after a
bus reset are actually handled in response to a SelfID interrupt
in a work item. This presents several problems.

First, and foremost, not all bus resets have a self id phase. This means
the PHY will remain in bus reset indefinitely.
Second, a significant window of time exists where the config ROM is invalid.
Third, phys DMA fails during this same window of time.
Fourth, AT contexts idling waits unnecessarily.

This rough RFC proposes to separate bus reset handling from self id, and
handles much of the immediately possible operations in irq. The remainder
are handled in a tasklet. The self id handling remains in the work item
to enable the TI self id workaround.

Besides recovering unresponsive controllers, with this patch:
1. the window of time the config ROM is invalid is very small.
2. the AT contexts' time-to-idle is significantly reduced because the contexts
   are halted sooner, thus allowing for the AT contexts to come to idle while
   waiting for the bus reset tasklet to run.

Some notes:
I'm not sure that the config ROM switch is foolproof -- I have to think some
more about this.
Waiting for the AT contexts to idle is now done with ints enabled; I think
this is ok but if not then maybe the at_context_flush() should be refactored
to disable the contexts before waiting for idle.
I'm not sure if the bus reset tasklet and self id work need to be synchronized;
I don't think so.

Peter Hurley (1):
  firewire: ohci: Separate bus reset from self id

 drivers/firewire/ohci.c | 199 +++++++++++++++++++++++++++++++-----------------
 drivers/firewire/ohci.h |   1 +
 2 files changed, 129 insertions(+), 71 deletions(-)

-- 
1.8.1.2




