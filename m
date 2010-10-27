From: Peter Hurley <phurley@charter.net>
Subject: [PATCH libraw1394 2/4] Refresh local_device ptr upon bus resets and
	device adds
Date: Wed, 27 Oct 2010 09:27:40 -0400
Message-Id: <1288186060-3100-1-git-send-email-phurley@charter.net>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

The local_device may become out of sync with the devices[]
array after bus resets and device adds. Ensure it stays synchronized.

Signed-off-by: Peter Hurley <phurley@charter.net>
---
 src/fw.c |    7 +++++++
 1 files changed, 7 insertions(+), 0 deletions(-)

diff --git a/src/fw.c b/src/fw.c
index 26bc85a..9eda999 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -293,6 +293,9 @@ handle_device_event(raw1394handle_t handle,
 		fwhandle->devices[i].node_id = u->bus_reset.node_id;
 		fwhandle->devices[i].generation = u->bus_reset.generation;
 
+		if (u->bus_reset.node_id == u->bus_reset.local_node_id)
+			fwhandle->local_device = &fwhandle->devices[i];
+
 		memcpy(&fwhandle->reset, &u->bus_reset, sizeof fwhandle->reset);
 		return fwhandle->bus_reset_handler(handle,
 						 u->bus_reset.generation);
@@ -425,6 +428,10 @@ handle_inotify(raw1394handle_t handle, struct epoll_closure *ec,
 		return -1;
 	}
 
+	if (reset.node_id == reset.local_node_id)
+		fwhandle->local_device = &fwhandle->devices[i];
+
+
 	return 0;
 }
 
-- 
1.7.0.4




