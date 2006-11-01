Message-ID: <45492ECE.9030904@s5r6.in-berlin.de>
Date: Thu, 02 Nov 2006 00:33:34 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: sbp2 driver status
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi list,

here is what I think needs to be done in sbp2. I once thought I get some
of this done during the summer, but as always there have been several
delays and distractions. Nonetheless I am still on to these things and,
alas, am sometimes discovering more of those in the process.

TODOs, listed in no particular order:
  - look into possible improvements of the SCSI error handlers
  - handle Unit_Charactersitics.mgt_ORB_timeout and .ORB_size (see the
    SBP-2 specification, clause 7.4.8)
  - handle Logical_Unit_Number.ordered (see SBP-2 clauses 4.6, 7.4.11,
    10.2)
  - handle src == 1 in status blocks (see SBP-2 clause 9.3)
  - reimplement the DMA mapping in absence of physical DMA so that
    bus_to_virt is no longer required
  - debug the handling of absent physical DMA
  - replace CONFIG_IEEE1394_SBP2_PHYS_DMA by automatic detection
    (this is easy but depends on the previous two TODO items)
  - make the parameter serialize_io configurable per device
  - move all requests to fetch agent registers into non-atomic context
    and replace all usages of sbp2util_node_write_no_wait by true
    transactions
  - convert to generic DMA mapping API to eliminate dependency on PCI
    (should be easy, except for the separate bus_to_virt problem)

Perhaps TODO (may not be worth the trouble):
  - make the parameter max_sectors configurable per device if this is
    possible without introducing extra Scsi_Host templates
  - use a single Scsi_Host instance for all SBP-2 devices
  - represent multi-unit devices under a single scsi_target
  - keep a unit around for a limited duration while suspended by nodemgr
    (i.e. sent into limbo), thus react more robustly on temporary loss
    of connection, e.g. due to bus reset storms or a nervous user
  - handle transitions of a node from one host to another (depends on
    the previous perhaps-TODO item)
  - use SBP-3's FAST_START register which is reportedly implemented by
    some newer OxSemi SBP-2 bridges

SBP-2 related TODOs for nodemgr:
  - handle the 5s not-ready period (see SBP-2 clause 7.1), requires a
    multi-threaded implementation of nodemgr, else bus scanning could
    be slowed down considerably
  - implement gap count optimization
-- 
Stefan Richter
-=====-=-==- =-== ---=-
http://arcgraph.de/sr/



