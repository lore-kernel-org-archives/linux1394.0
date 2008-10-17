Date: Sat, 18 Oct 2008 01:23:18 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [libraw1394 PATCH 06/10] Protect against resource leaks.
In-Reply-To: <tkrat.fe562ecde85dee55@s5r6.in-berlin.de>
Message-ID: <tkrat.5f46395ae8b885eb@s5r6.in-berlin.de>
References: <20080930210532.GA13543@hovland.org>
	<tkrat.fe562ecde85dee55@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, Erik Hovland <erik@hovland.org>

From: Erik Hovland <erik@hovland.org>
Date: Tue, 30 Sep 2008 14:05:32 -0700

Signed-off-by: Erik Hovland <erik@hovland.org>
---
 src/dispatch.c |   11 ++++++++---
 src/fw.c       |    4 +++-
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/src/dispatch.c b/src/dispatch.c
index 6786a52..567fbbc 100644
--- a/src/dispatch.c
+++ b/src/dispatch.c
@@ -48,7 +48,10 @@ raw1394handle_t raw1394_new_handle(void)
 		else if (handle) {
 			handle->is_fw = 1;
 			handle->mode.fw = fw_handle;
-		}
+		} else if (fw_handle)
+			fw_destroy_handle(fw_handle);
+		else if (ieee1394_handle)
+			ieee1394_destroy_handle(ieee1394_handle);
 	}
 	return handle;
 }
@@ -76,14 +79,16 @@ raw1394handle_t raw1394_new_handle_on_port(int port)
 		if (handle) {
 			handle->is_fw = 0;
 			handle->mode.ieee1394 = ieee1394_handle;
-		}
+		} else
+			ieee1394_destroy_handle(ieee1394_handle);
 	}
 	else if (fw_handle = fw_new_handle_on_port(port)) {
 		handle = (raw1394handle_t) malloc(sizeof(struct raw1394_handle));
 		if (handle) {
 			handle->is_fw = 1;
 			handle->mode.fw = fw_handle;
-		}
+		} else
+			fw_destroy_handle(fw_handle);
 	}
 	return handle;
 }
diff --git a/src/fw.c b/src/fw.c
index 2faa23c..4ef084d 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -503,8 +503,10 @@ fw_handle_t fw_new_handle_on_port(int port)
 	if (handle == NULL)
 		return NULL;
 
-	if (fw_set_port(handle, port) < 0)
+	if (fw_set_port(handle, port) < 0) {
+		fw_destroy_handle(handle);
 		return NULL;
+	}
 
 	return handle;
 }
-- 
1.5.6.4


-- 
Stefan Richter
-=====-==--- =-=- =--=-
http://arcgraph.de/sr/




