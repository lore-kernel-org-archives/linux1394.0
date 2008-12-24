Message-ID: <49521A8B.1090804@s5r6.in-berlin.de>
Date: Wed, 24 Dec 2008 12:18:35 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: firewire-cdev ABI: how to choose iso streaming speed?
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

none of the existing Linux kernel-to-userspace ABIs allow an initiator
program to figure out at which maximum speed an isochronous talker
(remote or local) can be configured (so that the intended listeners are
actually able to receive anything).

The ieee1394 driver still maintains the 1394-1995 SPEED_MAP CSR
(declared obsolete in 1394a-2000) but this only contains info derived
from self IDs and is therefore useless
  - if link speeds differ from PHY speeds,
  - if pairs of 1394b PHYs are present.
firewire-core does not implement SPEED_MAP.

Exporting the maximum possible speed between the local node's link and
any remote link would be simple because the kernel already has this
information; the only non-trivial part of that would be how to extend
the ABI for this purpose.

Exporting the maximum possible speed between an arbitrary pair of links
would be more involved because then we would have to read PHY registers.
However, this information seems less interesting since the possible
speed between link A and link B cannot be lower than the
minimum(possible speed between local link and link A, possible speed
between local link and link B).

Do I see a problem where there is none?  How do FFADO and libdc1394
approach this issue?
-- 
Stefan Richter
-=====-==--- ==-- ==---
http://arcgraph.de/sr/



