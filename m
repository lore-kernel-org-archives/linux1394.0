Date: Thu, 28 Feb 2008 20:50:26 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/4] firewire: trivial fw-sbp2 updates
Message-ID: <tkrat.efdb1b5f8ccb3cbd@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

I'll follow up with four simple fw-sbp2 patches:

 1/4 firewire: fw-sbp2: remove usages of fw_memcpy_to_be32
 2/4 firewire: fw-sbp2: simplify some macros
 3/4 firewire: fw-sbp2: remove unnecessary memset
 4/4 firewire: fw-sbp2: reduce log noise

 drivers/firewire/fw-sbp2.c |  110 ++++++++++++++-----------------------
 1 file changed, 44 insertions(+), 66 deletions(-)
-- 
Stefan Richter
-=====-==--- --=- ===--
http://arcgraph.de/sr/




