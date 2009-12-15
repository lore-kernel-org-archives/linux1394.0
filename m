Message-ID: <4B274305.905@ladisch.de>
Date: Tue, 15 Dec 2009 09:04:21 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH 0/4] FCP multiplexing
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This patch series changes the address handlers so that they can be
restricted to requests from a specific node.

 drivers/firewire/core-cdev.c        |    3 -
 drivers/firewire/core-transaction.c |   73 ++++++++++++++++++----------
 drivers/firewire/net.c              |    1
 drivers/firewire/sbp2.c             |    1
 include/linux/firewire-cdev.h       |    4 +
 include/linux/firewire.h            |   13 ++++
 6 files changed, 68 insertions(+), 27 deletions(-)



