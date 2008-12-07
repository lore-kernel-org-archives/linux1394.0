Date: Sun, 7 Dec 2008 14:42:02 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394 2/2 update] testlibraw: test
	raw1394_read_cycle_timer()
In-Reply-To: <tkrat.c9fcd4b02ac31b1e@s5r6.in-berlin.de>
Message-ID: <tkrat.0c3670ca33e412a9@s5r6.in-berlin.de>
References: <tkrat.18707334623a3c34@s5r6.in-berlin.de>
	<tkrat.c9fcd4b02ac31b1e@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

Cycles shift is 12, not 13.

 tools/testlibraw.c |   23 +++++++++++++++++++++++
 1 files changed, 23 insertions(+), 0 deletions(-)

diff --git a/tools/testlibraw.c b/tools/testlibraw.c
index 9b31a3a..82b8ee5 100644
--- a/tools/testlibraw.c
+++ b/tools/testlibraw.c
@@ -14,6 +14,7 @@
 #include <string.h>
 #include <sys/poll.h>
 #include <stdlib.h>
+#include <time.h>
 #include <arpa/inet.h>
 
 #include "../src/raw1394.h"
@@ -137,6 +138,27 @@ test_config_rom(raw1394handle_t handle)
 	printf("    update_config_rom returned %d\n", retval);
 }
 
+static void
+read_cycle_timer(raw1394handle_t handle)
+{
+	u_int32_t ct;
+	u_int64_t local_time;
+	time_t seconds;
+	int retval;
+
+	retval = raw1394_read_cycle_timer(handle, &ct, &local_time);
+	if (retval < 0) {
+		perror("\n  - raw1394_read_cycle_timer failed with error");
+		return;
+	}
+
+	printf("\n  - cycle timer: %d seconds, %d cycles, %d sub-cycles\n",
+	       ct >> 25, (ct >> 12) & 0x1fff, ct & 0xfff);
+	seconds = local_time / 1000000;
+	printf("    local time: %lld us = %s",
+	       (unsigned long long)local_time, ctime(&seconds));
+}
+
 int test_card(int card)
 {
 	raw1394handle_t handle;
@@ -223,6 +245,7 @@ int test_card(int card)
 	test_fcp(handle);
 	read_topology_map(handle);
 	test_config_rom(handle);
+	read_cycle_timer(handle);
 
 	printf("\n  - posting 0xdeadbeef as an echo request\n");
 	raw1394_echo_request(handle, 0xdeadbeef);
-- 
1.5.6.4


-- 
Stefan Richter
-=====-==--- ==-- --===
http://arcgraph.de/sr/




