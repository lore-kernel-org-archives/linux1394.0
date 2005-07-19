Message-ID: <42DD6665.6070909@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 1394b Fiber Optic
References: <20050713142931.GK32480@kalle.ardoe.net> <42D5B8DC.4080008@s5r6.in-berlin.de> <20050714101511.GO32480@kalle.ardoe.net> <42D6CCED.1060903@s5r6.in-berlin.de> <20050715121943.GA26787@kalle.ardoe.net> <42D84219.70406@s5r6.in-berlin.de> <20050718073217.GC26787@kalle.ardoe.net> <42DBFCE9.4060603@s5r6.in-berlin.de> <20050719113055.GD26516@kalle.ardoe.net>
In-Reply-To: <20050719113055.GD26516@kalle.ardoe.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 19 13:52:11 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Hakan Ardo <hakan@debian.org>

Hakan Ardo wrote:
> OK, so where is the bus options red?

In the nodemgr (node manager) kernel daemon. It is a thread that sits
there and waits for bus resets. After a bus reset he fetches the config
ROM (including the bus options) from all nodes, binds drivers to them,
and performs a few high-level bus management functions. Start studying
nodemgr at nodemgr_host_thread().

It may be a bit difficult to track what nodemgr does how, since he
heavily relies on the csr1212 library and on Linux' driver core. Lots
of hooks on hooks and callbacks behind callbacks.

For example, nodemgr supplies csr1212 with nodemgr_bus_read() as the
function for read transactions over FireWire (csr1212 is prepared for
other IEEE 1212 compliant buses too). It then lets csr1212 fetch and
cache the config ROM. Nodemgr already accesses the bus options a) to
show it in sysfs and b) to decide whether a cached ROM from a previous
bus reset can still be used after the last reset...

Anyway. Back to the topic. In my opinion, there should be two things
implemented:

1. nodemgr_bus_read() should issue read requests at S100 either as long
    as reading the bus_info_block was not finished (it is the first
    portion of the ROM that is read), or if a request at higher speed
    failed.

2. Nodemgr should update the speed map as soon as he obtained the
    bus_info_block.

The 2nd part is easy, but the 1st one is tricky. Currently, hpsb_read()
which is called by nodemgr_bus_read() trusts the speed map. Actually,
hpsb_read() eventually calls hpsb_send_packet() --- and this is where
the speed map is used to specify the transmission speed. So we need
quite a lot of new code to circumvent hpsb_read()/hpsb_send_packet()
for forced S100 reads.

[...Well, in theory we could do without such additional code:
nodemgr_bus_read() could still use hpsb_read() but reduce the speed by
manipulating the speed map. But I advise against it because it would
either lead into chaos, or to extreme waste of bandwidth while nodemgr
is active reading ROMs, or both...]

I would suggest you simply start by copying code and try out how the
link speed recognition works for you. Once you have it running, you
could clean everything up by moving duplicated code into shared helper
functions. Remember to not change call parameters or behaviour of
functions that ieee1394 exports for other drivers. (See the end of
ieee1394_core.c for a taboo list.)

There remains a basic problem that cannot be easily solved: Other
software, be it a driver or userspace software, may try to access the
node before nodemgr corrected its speed map entry with the link speed.
I believe this remaining deficit is acceptable. We can lower that risk
a bit by further optimizations in nodemgr; but that's another story.
-- 
Stefan Richter
-=====-=-=-= -=== =--==
http://arcgraph.de/sr/



