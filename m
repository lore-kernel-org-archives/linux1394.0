Message-ID: <47AAB80C.1080506@s5r6.in-berlin.de>
Date: Thu, 07 Feb 2008 08:49:32 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire-core: bugs in the topology code and in device parsing
References: <47A61A7F.5070601@s5r6.in-berlin.de>
In-Reply-To: <47A61A7F.5070601@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> Here is a bug which I observed a few times now (very rarely though):
> 
>   - Something is plugged in, but the topology code tells the device
>     management code to remove an existing node rather than to add a
>     new node.  I haven't looked into the details yet.

I also observed once when I had 3 nodes (plus local node) on the bus and
plugged 1 out, that the other 2 nodes where removed, then added again.

Seems the topology scanning is correct, but the bug is that fw-core
doesn't debounce bus parsing after bus reset.  The ieee1394 nodemgr
always waits a little bit before doing anything after self ID complete
event, in order to catch another quickly succeeding self ID complete event.

IEEE 1394a's PHY layer specification has some precautions against bus
reset bursts when connectors are plugged in and out, but there is
apparently still a possibility for several bus reset events and even
several self ID complete events to happen.

Right now I see two ways to fix this:

  - Reform quick series of "node removed"..."node added" events into a
    "node updated" event.

  - Add a new temporary fw_device state, "connection lost".  A "node
    removed" event will transition the fw_device into connection lost.
    After a timeout, another transition into shutdown follows, unless
    a node with same GUID was added in the meantime.  Then that "node
    added event" transitions the existing fw_device back into active
    state and calls its driver update callback.
    (We also might want to split driver update callbacks into
    update_early and update_late.  The former informs the driver about
    bus generation change and could perhaps even run in tasklet context.
    The latter tells the driver that fw_device generation is current
    again.)

The latter way seems more attractive to me because I have a clearer
picture how to implement it and because it adds additional value:  For
example, if you have a daisy chain of devices A--B--C, you could remove
B and quickly plug C into A and not loose C's fw_device.
-- 
Stefan Richter
-=====-==--- --=- --===
http://arcgraph.de/sr/



