Message-ID: <42F48F26.1020207@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: ieee1394 and gap count
References: <B24387D33D980A478A2BE113479D3D4644D203@SERVER-FILE-4> <42F3161A.8030304@s5r6.in-berlin.de>
In-Reply-To: <42F3161A.8030304@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug  6 03:23:20 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> This additional bus reset after sending the PHY packet has to be
> integrated well with the IRM and node/driver management functions
> of ieee1394's nodemgr.

...and the bus reset after local config ROM updates, currently
implemented as a workqueue, should be integrated with the various
resets for bus management too.

So there are these types of bus resets:
  0. caused a) by hardware or b) by software on external nodes
  1. triggered by userspace through raw1394
  2. hosts.c: after local ROM updates
  3. nodemgr.c: if !host.is_irm, to become root node if the current
     IRM is less capable than our driver
  4. nodemgr.c: if host.is_irm, to become root node if the current
     root node is not cycle master capable
  5. not yet implemented: if host.is_busmgr, after setting a new
     gap count
     (As I argued yesterday, we should go for bus manager role if we
     implement gap count optimization, since gap count optimization
     in a mere IRM is complicated by the 625ms delay. Furthermore,
     there should be a module load parameter that switches contention
     for bus manager role on or off.)

Type 0.a must and 0.b may cause the gap count fall back to 63. If
host.is_busmgr, we should perform gap count optimization after a
reset of type 0.

Type 1: What are your opinions on this one? If host.is_busmgr,
should we inject a PHY packet (which sets the gap count) right
before a user-requested bus reset is performed? If in doubt, we
could add further type flags to raw1394_reset_bus_new(handle, type)
which either suppress or allow the base driver to perform gap count
optimization during user-requested bus resets. The question remains
what should be the default behavior for raw1394_reset_bus_new() as
well as raw1394_reset_bus(): Suppress or allow gap count optimization.

Type 2: IMO we should inject that PHY packet there if host.is_busmgr.
Else the gap count would fall needlessly back to 63 whenever the
delayed reset after ROM update occurred.

Type 3 and 4: The states host.is_irm and host.is_busmgr are per se
independent. For the same reason as for type 2, the PHY packet should
be injected before resets of type 3 and 4 if host.is_busmgr.

Furthermore, whenever a reset of type 3...5 is to be performed (maybe
even a reset of type 1), we should check whether a reset of type 2 is
pending, cancel it, but update the bus info block of course.
-- 
Stefan Richter
-=====-=-=-= =--- --==-
http://arcgraph.de/sr/



