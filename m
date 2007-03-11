Date: Sun, 11 Mar 2007 22:42:19 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 00/11] some cleanups again
Message-ID: <tkrat.a0e98029eed77020@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I am still spiralling about the known bugs in ieee1394, ohci1394 et al. 
It is hard to tell though whether I am on the inbound or outbound
rotation.  Anyway, here are some more cleanups produced along the way.

The first half deals with ohci194:

 drivers/ieee1394/ohci1394.c |  255 ++++++++++++++++++------------------
 1 file changed, 134 insertions(+), 121 deletions(-)

The other kicks some cruft out of csr1212:

 drivers/ieee1394/config_roms.c           |   14
 drivers/ieee1394/csr1212.c               |  556 ++++++++---------------
 drivers/ieee1394/csr1212.h               |  446 ++----------------
 drivers/ieee1394/ieee1394_core.c         |    9
 drivers/ieee1394/ieee1394_transactions.c |    1
 drivers/ieee1394/nodemgr.c               |    2
 6 files changed, 270 insertions(+), 758 deletions(-)

There are still a lot of abstractions and less than essential services
provided by csr1212 which could be thrown out.  For example, the bus-
agnostic design of csr1212 stands in the way of simpler but more robust
config ROM fetching routines in nodemgr.  I don't know though if I will
proceed further into the csr1212 jungle; Juju is making a lot of
progress...

01/11 ieee1394: ohci1394: remove useless casts and dereferences
02/11 ieee1394: ohci1394: optimize devctl RECV_SET_CHANNEL_MASK
03/11 ieee1394: ohci1394: serialize reset requests and irq handler
04/11 ieee1394: ohci1394: adjust whitespace
05/11 ieee1394: ohci1394: tweak lookup tables
06/11 ieee1394: remove unused csr1212 code
07/11 ieee1394: drop csr1212's support for external compilation
08/11 ieee1394: csr1212: rename some types
09/11 ieee1394: stricter error checks in csr1212
10/11 ieee1394: de-inline some functions
11/11 ieee1394: replace vmalloc by kmalloc in csr1212
-- 
Stefan Richter
-=====-=-=== --== -=-==
http://arcgraph.de/sr/




