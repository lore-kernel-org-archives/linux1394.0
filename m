Date: Sun, 7 Jun 2009 23:38:54 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Current IPv4 over 1394 patches
Message-ID: <tkrat.9bb1809b35e20197@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>

Hi list,

this is what I got at the moment.  I allowed myself to push this out to
a new "net" branch at linux1394-2.6.git:

    git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git net
    http://git.kernel.org/?p=linux/kernel/git/ieee1394/linux1394-2.6.git;a=shortlog;h=net

However, nothing in it is put in stone; I only uploaded it in case that
anybody likes to have a look at this via git or gitweb.

Take care --- I only compile-tested it; I did not a single runtime test
yet. :-(  But it is at least sparse-clean now except for a warning about
a conditionally taken spinlock.  Some potential fixes for CPU
architectures which can't perform unaligned accesses are in it --- and
an unknown number of new bugs from me...

On a whim, I chose to rename the driver to "firewire-net".  It should
become a combined IPv4 + IPv6 driver eventually, in a distant future.

During the next week, I will look at the lifetime management of the
netdev and peer node objects.  Also, bus generation/ bus reset handling
seems interesting, but maybe I defer this until after an LKML review
posting.


Shortlog, diffstat, changelog:

Jay Fenlason (1):
      firewire: add IPv4 support

Stefan Richter (2):
      firewire: net: add Kconfig item, rename driver
      firewire: net: style changes

 drivers/firewire/Kconfig     |   12 +
 drivers/firewire/Makefile    |    4 +-
 drivers/firewire/core-card.c |    4 +
 drivers/firewire/core-iso.c  |    7 +
 drivers/firewire/core.h      |   87 --
 drivers/firewire/net.c       | 1708 ++++++++++++++++++++++++++++++++++
 drivers/ieee1394/Kconfig     |    2 +-
 include/linux/firewire.h     |   91 ++
 8 files changed, 1826 insertions(+), 89 deletions(-)
 create mode 100644 drivers/firewire/net.c


From: Jay Fenlason <fenlason@redhat.com>
Date: Mon, 18 May 2009 13:08:06 -0400
Subject: [PATCH] firewire: add IPv4 support

Implement IPv4 over IEEE 1394 as per RFC 2734 for the newer firewire
stack.  This feature has only been present in the older ieee1394 stack
via the eth1394 driver.

Still to do:
  - fix ipv4_priv and ipv4_node lifetime logic
  - fix determination of speeds and max payloads
  - fix bus reset handling
  - fix unaligned memory accesses
  - fix coding style
  - further testing/ improvement of fragment reassembly
  - perhaps multicast support

Signed-off-by: Jay Fenlason <fenlason@redhat.com>
Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de> (rebased, copyright note, changelog)
---
 drivers/firewire/Makefile    |    2 +
 drivers/firewire/core-card.c |    4 +
 drivers/firewire/core-iso.c  |    7 +
 drivers/firewire/core.h      |   87 --
 drivers/firewire/fw-ipv4.c   | 1819 ++++++++++++++++++++++++++++++++++++++++++
 include/linux/firewire.h     |   94 +++
 6 files changed, 1926 insertions(+), 87 deletions(-)
 create mode 100644 drivers/firewire/fw-ipv4.c


From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Date: Sun, 7 Jun 2009 22:57:53 +0200
Subject: [PATCH] firewire: net: add Kconfig item, rename driver

The driver is now called firewire-net.  It might implement the transport
of other networking protocols in the future, notably IPv6 per RFC 3146.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/Kconfig              |   12 ++++++++++++
 drivers/firewire/Makefile             |    6 +++---
 drivers/firewire/{fw-ipv4.c => net.c} |    2 +-
 drivers/ieee1394/Kconfig              |    2 +-
 4 files changed, 17 insertions(+), 5 deletions(-)
 rename drivers/firewire/{fw-ipv4.c => net.c} (99%)


From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Date: Sun, 7 Jun 2009 22:57:53 +0200
Subject: [PATCH] firewire: net: style changes

Change names of types, variables, functions.
Omit debug code.
Use get_unaligned*, put_unaligned*.
Annotate big endian data.
Handle errors in __init.
Change whitespace.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/core-card.c |    2 +-
 drivers/firewire/net.c       | 2041 ++++++++++++++++++++----------------------
 include/linux/firewire.h     |    9 +-
 3 files changed, 969 insertions(+), 1083 deletions(-)

-- 
Stefan Richter
-=====-==--= -==- --===
http://arcgraph.de/sr/




