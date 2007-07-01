Date: Sun, 1 Jul 2007 13:52:05 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/6] misc fw-sbp2 updates
Message-ID: <tkrat.11d404574f2001db@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>

Coming as follow-ups:

1/6 firewire: fw-sbp2: correctly dereference by container_of
2/6 firewire: fw-sbp2: use correct speed in sbp2_agent_reset
3/6 firewire: fw-sbp2: memset wants string.h
4/6 firewire: fw-sbp2: correctly align page tables
5/6 firewire: fw-sbp2: add a boundary check
6/6 firewire: fw-sbp2: preallocate command ORB and page table

 drivers/firewire/fw-sbp2.c |  162 ++++++++++++++++++++-----------------
 1 file changed, 90 insertions(+), 72 deletions(-)
-- 
Stefan Richter
-=====-=-=== -=== ----=
http://arcgraph.de/sr/




