Date: Wed, 14 Mar 2007 00:25:14 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/5] a few more csr1212 touch-ups
Message-ID: <tkrat.657deb536f191e39@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Couldn't resist:

 drivers/ieee1394/csr1212.c |  388 +++++++++++++++++++++------------------------
 drivers/ieee1394/csr1212.h |   31 +--
 2 files changed, 200 insertions(+), 219 deletions(-)

[PATCH 1/5] ieee1394: csr1212: coding style
[PATCH 2/5] ieee1394: shrink csr1212_new_string_descriptor_leaf
[PATCH 3/5] ieee1394: csr1212: warn on unreachable code
[PATCH 4/5] ieee1394: csr1212: more sensible names for jump targets
[PATCH 5/5] ieee1394: csr1212: log if devices have CRC errors in their ROM
-- 
Stefan Richter
-=====-=-=== --== -===-
http://arcgraph.de/sr/




