Date: Sun, 18 Dec 2011 11:29:05 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394] make a symbol static
Message-ID: <20111218112905.762b9195@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This symbol should not be exported.  Fixes commit db5f202d5d0.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 src/fw.c |    2 +-
 1 files changed, 1 insertions(+), 1 deletions(-)

diff --git a/src/fw.c b/src/fw.c
index cfaab13..094f320 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -1337,7 +1337,7 @@ send_request_sync(raw1394handle_t handle, int tcode,
 	return ret;
 }
 
-int
+static int
 read_config_rom(fw_handle_t handle, nodeid_t node, nodeaddr_t addr,
 	     size_t length, quadlet_t *buffer)
 {
-- 
Stefan Richter
-=====-==-== ==-- =--=-
http://arcgraph.de/sr/



