Date: Sat, 26 Dec 2009 01:41:34 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/3] firewire: small refactoring
Message-ID: <tkrat.d7a89db5096e31cd@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux-kernel@vger.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

This moves some functionality related to config ROM parsing into a core
function for use by drivers (repost of a patch from Clemens Ladisch to
linux1394-devel), plus small related bits.

firewire: add fw_csr_string() helper function
firewire: core: fw_csr_string addendum
firewire: qualify config ROM cache pointers as const pointers

 drivers/firewire/core-device.c          |  127 ++++++++++++++++--------
 drivers/firewire/sbp2.c                 |    5 
 drivers/media/dvb/firewire/firedtv-fw.c |   39 -------
 include/linux/firewire.h                |   11 +-
 4 files changed, 103 insertions(+), 79 deletions(-)
-- 
Stefan Richter
-=====-==--= ==-- ==-=-
http://arcgraph.de/sr/




