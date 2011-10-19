Date: Wed, 19 Oct 2011 13:30:39 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libiec61883] Increase 1394 transaction retry delay for old
	camcorders.
Message-ID: <20111019133039.1bce201a@stein>
In-Reply-To: <20111019132536.4aa84f05@stein>
References: <20111019132536.4aa84f05@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>, linux1394-devel@lists.sourceforge.net

Some older Panasonic made camcorders (Panasonic AG-EZ30 and NV-DX110,
Grundig Scenos DLC 2000) reject requests with ack_busy_X if a request is
sent immediately after they sent a response to a prior transaction.

One or two retries after about 10 millisecods works reliably with these
camcorders, whereas the former 20 microseconds delay was too low,
especially with current kernels with possibly lower 1394 transaction
handling latency than with older kernels.

This change also introduces transaction retries to lock compare-swap
transactions used for plug register access.
---
 src/cooked.c |   21 +++++++++++++++++++--
 src/cooked.h |    5 +++++
 src/plug.c   |    2 +-
 3 files changed, 25 insertions(+), 3 deletions(-)

diff --git a/src/cooked.c b/src/cooked.c
index 6f41618..8b07617 100644
--- a/src/cooked.c
+++ b/src/cooked.c
@@ -35,10 +35,10 @@
 
 
 /* maximum number of retry attempts on raw1394 async transactions */
-#define MAXTRIES 20
+#define MAXTRIES 10
 
 /* amount of delay in nanoseconds to wait before retrying raw1394 async transaction */
-#define RETRY_DELAY 20000
+#define RETRY_DELAY (10 * 1000 * 1000)
 
 int
 iec61883_cooked_read(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
@@ -71,3 +71,20 @@ iec61883_cooked_write(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
     }
     return -1;
 }
+
+int
+iec61883_cooked_lock(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
+                    unsigned int extcode, quadlet_t data, quadlet_t arg,
+                    quadlet_t *result)
+{
+    int retval, i;
+	struct timespec ts = {0, RETRY_DELAY};
+    for (i = 0; i < MAXTRIES; i++) {
+        retval = raw1394_lock (handle, node, addr, extcode, data, arg, result);
+        if (retval < 0 && errno == EAGAIN)
+            nanosleep(&ts, NULL);
+        else
+            return retval;
+    }
+    return -1;
+}
diff --git a/src/cooked.h b/src/cooked.h
index 80eb345..3b64175 100644
--- a/src/cooked.h
+++ b/src/cooked.h
@@ -27,6 +27,11 @@ int
 iec61883_cooked_write(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
             size_t length, quadlet_t *data);
 
+int
+iec61883_cooked_lock(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
+		unsigned int extcode, quadlet_t data, quadlet_t arg,
+		quadlet_t *result);
+
 /*
  * constants for use with raw1394 ARM
  * The following probably should be in raw1394.h
diff --git a/src/plug.c b/src/plug.c
index 734e322..bd62487 100644
--- a/src/plug.c
+++ b/src/plug.c
@@ -72,7 +72,7 @@ iec61883_plug_set(raw1394handle_t h, nodeid_t n, nodeaddr_t a, quadlet_t value)
 		/* convert endian */
 		compare = htonl(compare);
 		swap = htonl(value);
-		result = raw1394_lock( h, n, CSR_REGISTER_BASE + a, EXTCODE_COMPARE_SWAP, swap, compare, &new);
+		result = iec61883_cooked_lock( h, n, CSR_REGISTER_BASE + a, EXTCODE_COMPARE_SWAP, swap, compare, &new);
 		if (new != compare)
 			result = -EAGAIN;
 	}
-- 
1.7.3.4


-- 
Stefan Richter
-=====-==-== =-=- =--==
http://arcgraph.de/sr/



