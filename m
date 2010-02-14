Date: Sun, 14 Feb 2010 18:44:49 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/4] firewire: a hardware quirk workaround and related bits
Message-ID: <tkrat.a3f2efe539e59c19@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux-kernel@vger.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

Following in replies:

[PATCH 1/4 resend] firewire: ohci: work around cycle timer bugs on VIA controllers
[PATCH 2/4] firewire: ohci: enable cycle timer fix on ALi and NEC controllers
[PATCH 3/4] firewire: get_cycle_timer optimization and cleanup
[PATCH 4/4] firewire: remove incomplete Bus_Time CSR support

 firewire/core-cdev.c        |   17 +++----
 firewire/core-transaction.c |   17 ++-----
 firewire/core.h             |    2
 firewire/ohci.c             |   83 ++++++++++++++++++++++++++----------
 4 files changed, 75 insertions(+), 44 deletions(-)
-- 
Stefan Richter
-=====-==-=- --=- -===-
http://arcgraph.de/sr/




