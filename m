Date: Sat, 5 Jun 2010 17:09:23 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394 1/7] Fix double free in raw1394_destroy_handle.
In-Reply-To: <tkrat.d11bf14137977e95@s5r6.in-berlin.de>
Message-ID: <tkrat.c4abbc084c807e93@s5r6.in-berlin.de>
References: <tkrat.d11bf14137977e95@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Dan Dennedy <dan@dennedy.org>

Both fw_destroy_handle and ieee1394_destroy_handle deallocate the handle.  This is also
expected by other callers of fw_destroy_handle and ieee1394_destroy_handle.

Therefore, remove free(handle) from the raw1394_destroy_handle dispatcher which has been
a double-free bug (e.g. prominently seen in the jackd+ffado shutdown path).

While at it, also remove superfluous free(handle) in branches of raw1394_new_handle and
raw1394_new_handle_on_port that were always just a free(NULL).

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 src/dispatch.c |   13 ++++---------
 1 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/src/dispatch.c b/src/dispatch.c
index 17eb28d..c6ff332 100644
--- a/src/dispatch.c
+++ b/src/dispatch.c
@@ -49,10 +49,8 @@ try_fw:
 		handle->is_fw = 1;
 		handle->mode.fw = fw_handle;
 		return handle;
-	}
-
-	free(handle);
-	return NULL;
+	} else
+		return NULL;
 }
 
 void raw1394_destroy_handle(raw1394handle_t handle)
@@ -64,7 +62,6 @@ void raw1394_destroy_handle(raw1394handle_t handle)
 		fw_destroy_handle(handle->mode.fw);
 	else
 		ieee1394_destroy_handle(handle->mode.ieee1394);
-	free(handle);
 }
 
 raw1394handle_t raw1394_new_handle_on_port(int port)
@@ -89,10 +86,8 @@ raw1394handle_t raw1394_new_handle_on_port(int port)
 		handle->is_fw = 1;
 		handle->mode.fw = fw_handle;
 		return handle;
-	}
-
-	free(handle);
-	return NULL;
+	} else
+		return NULL;
 }
 
 int raw1394_busreset_notify (raw1394handle_t handle, int off_on_switch)
-- 
1.6.4.4


-- 
Stefan Richter
-=====-==-=- -==- --=-=
http://arcgraph.de/sr/





