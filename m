Date: Tue, 10 Mar 2009 20:58:39 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/5] firewire: cdev interface updates
Message-ID: <tkrat.700492025c5bb3e8@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

I'll follow up with these proposed updates to the character device file
interface of firewire-core:

 firewire: cdev: amendment to "add ioctl to query maximum transmission speed"
 firewire: cdev: secure add_descriptor ioctl
 firewire: cdev: fix race of ioctl_send_request with bus reset
 firewire: cdev: simplify FW_CDEV_IOC_SEND_REQUEST return value
 firewire: cdev: add closure to async stream ioctl

 drivers/firewire/fw-cdev.c        |   79 ++++++++++++++----------------
 drivers/firewire/fw-transaction.c |   42 ++++++---------
 drivers/firewire/fw-transaction.h |    9 +--
 include/linux/firewire-cdev.h     |   73 ++++++++++++---------------
 4 files changed, 93 insertions(+), 110 deletions(-)

Please comment.
-- 
Stefan Richter
-=====-==--= --== -=-=-
http://arcgraph.de/sr/





