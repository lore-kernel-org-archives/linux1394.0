Message-ID: <466BE813.6040207@s5r6.in-berlin.de>
Date: Sun, 10 Jun 2007 14:01:23 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Juju bug: wrong node->max_speed
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>

Similar to the old stack until a while ago, Juju does not support
  - 1394b PHY ports which operate at less than S800
    (unless that's because they are connected to an 1394a port),
  - nodes with link layer controller which is slower than its PHY.

This can be reproduced with commodity hardware.  When I connect an 1394b
card with 1394b disk via 6-pin cable, I get:

> scsi15 : SBP-2 IEEE-1394
> firewire_sbp2: management write failed, rcode 0x14
> firewire_core: created new fw device fw2 (0 config rom retries)
> firewire_sbp2: management write failed, rcode 0x14
> firewire_sbp2: management write failed, rcode 0x14
> firewire_sbp2: management write failed, rcode 0x14
> firewire_sbp2: management write failed, rcode 0x14
> firewire_sbp2: management write failed, rcode 0x14
> firewire_sbp2: failed to login to fw1.0

That's RCODE_NO_ACK.

The bug hits after the config ROM was read by fw-core because the whole
ROM is read at S100.  (Side note:  Could be optimized.)

When this bug existed in the old stack, we got it reported by few people
who used industrial hardware (examples: a camera with S800 PHY but S400
link; special-purpose S400B cards) but also from one user with commodity
1394b hardware who wanted to use a 6-pin (or 6-to-9-pin) cable because
he hadn't a 9-pin cable at hand.  So we should fix this in Juju too
eventually.

Beware when you reproduce this:  Some 1394b devices with 6-pin port are
buggy and don't tie this port down to legacy mode.  IOW they use beta
mode on this port if it is connected with a beta or bilingual port.  My
1394b Sunix PCIe card actually has this bug.  The above log was with
card|9-pin --- 6-pin|disk.  The other way around, with card|6-pin ---
9-pin|disk, I get full S800:

> scsi16 : SBP-2 IEEE-1394
> firewire_core: created new fw device fw1 (0 config rom retries)
> firewire_sbp2: logged in to sbp2 unit fw1.0 (0 retries)
> firewire_sbp2:  - management_agent_address:    0xfffff0030000
> firewire_sbp2:  - command_block_agent_address: 0xfffff0100000
> firewire_sbp2:  - status write address:        0x000100000000
> scsi 16:0:0:0: Direct-Access-RBC ST340083 2A               3.03 PQ: 0 ANSI: 4
> sd 16:0:0:0: [sdd] 781422768 512-byte hardware sectors (400088 MB)
[...]
# hdparm -tT /dev/sdd

/dev/sdd:
 Timing cached reads:   5138 MB in  2.00 seconds = 2572.60 MB/sec
 Timing buffered disk reads:  174 MB in  3.03 seconds =  57.51 MB/sec
-- 
Stefan Richter
-=====-=-=== -==- -=-=-
http://arcgraph.de/sr/



