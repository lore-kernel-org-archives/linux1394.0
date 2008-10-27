Date: Mon, 27 Oct 2008 23:24:55 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [patch 2.6.27.y 0/6] firewire: proposed patches for -stable
Message-ID: <tkrat.df6e0a4afb92ef6e@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stable@kernel.org
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Hi -stable folks,

please consider to add the following fixes for the 2.6.27.y series.
Coming up as replies:

1/6  firewire: fix setting tag and sy in iso transmission
2/6  firewire: fix ioctl() return code
3/6  firewire: Survive more than 256 bus resets
4/6  firewire: fix struct fw_node memory leak
5/6  firewire: fw-sbp2: delay first login to avoid retries
6/6  firewire: fw-sbp2: fix races

 drivers/firewire/fw-cdev.c        |    6 ++--
 drivers/firewire/fw-sbp2.c        |   38 +++++++++++++++++++++---------
 drivers/firewire/fw-topology.c    |    6 +++-
 drivers/firewire/fw-transaction.h |    2 -
 4 files changed, 35 insertions(+), 17 deletions(-)

Thanks,
-- 
Stefan Richter
-=====-==--- =-=- ==-==
http://arcgraph.de/sr/





