From: Peter Hurley <phurley@charter.net>
Subject: [PATCH libraw1394 1/4] Removed early return from fw backend bus reset
	handling
Date: Wed, 27 Oct 2010 09:25:53 -0400
Message-Id: <1288185953-3015-1-git-send-email-phurley@charter.net>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

The early out branch was left-over from before differentiated file
permissions. Should have been removed with commit a59532c835c2a0c40.

Signed-off-by: Peter Hurley <phurley@charter.net>
---
 src/fw.c |    3 ---
 1 files changed, 0 insertions(+), 3 deletions(-)

diff --git a/src/fw.c b/src/fw.c
index 9e942da..26bc85a 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -293,9 +293,6 @@ handle_device_event(raw1394handle_t handle,
 		fwhandle->devices[i].node_id = u->bus_reset.node_id;
 		fwhandle->devices[i].generation = u->bus_reset.generation;
 
-		if (u->bus_reset.node_id != u->bus_reset.local_node_id)
-			return 0;
-
 		memcpy(&fwhandle->reset, &u->bus_reset, sizeof fwhandle->reset);
 		return fwhandle->bus_reset_handler(handle,
 						 u->bus_reset.generation);
-- 
1.7.0.4




