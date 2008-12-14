Date: Sun, 14 Dec 2008 19:17:16 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/4] firewire: cdev resources and events...
In-Reply-To: <492AEF9D.5010307@s5r6.in-berlin.de>
Message-ID: <tkrat.7bf80e1dd5c90f36@s5r6.in-berlin.de>
References: <20081124163728.GA5826@redhat.com>
	<492AEED8.9030102@s5r6.in-berlin.de>
	<492AEF9D.5010307@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>, linux-kernel@vger.kernel.org

Coming in follow-ups:
1/4 firewire: cdev: fix race of fw_device_op_release with bus reset
2/4 firewire: cdev: use an idr rather than a linked list for resources
3/4 firewire: cdev: address handler input validation
4/4 firewire: core: remove outdated comment

 drivers/firewire/fw-cdev.c        |  180 ++++++++++++++++++++----------
 drivers/firewire/fw-transaction.c |   34 +++--
 2 files changed, 142 insertions(+), 72 deletions(-)
-- 
Stefan Richter
-=====-==--- ==-- -===-
http://arcgraph.de/sr/




