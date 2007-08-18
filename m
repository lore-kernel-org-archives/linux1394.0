Message-ID: <46C6F109.50501@s5r6.in-berlin.de>
Date: Sat, 18 Aug 2007 15:15:53 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: fw-ohci: failure paths in bus_reset_tasklet
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Kristian,

if a problem is encountered while handling a bus reset (or rather, a
selfID complete event), the tasklet returns after part of its work done:

  - If the node ID is invalid, the tasklet returns and everything is
    left in the old state.  Doesn't the stack operate with a stale bus
    generation now?

  - If a selfID packet is invalid (2nd quadlet is not the inverse of the
    first quadlet), /no/ error handling is done --- bus_reset_tasklet
    proceeds happily.  Shouldn't we reject wrong selfIDs?

  - If the selfID generation has changed while reading the selfID
    buffer, ohci->node_id (and ohci->self_id_buffer) was already
    updated, but the tasklet returns.  Ditto, doesn't the stack operate
    with a stale bus generation now?
-- 
Stefan Richter
-=====-=-=== =--- =--=-
http://arcgraph.de/sr/



