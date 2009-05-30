Date: Sun, 31 May 2009 00:31:13 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394] Match only /dev/fw[0-9]* as firewire-core device
	files
Message-ID: <tkrat.7aa285e837cb1b86@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Previously, /dev/fw* and hence files like /dev/fwmonitor were probed
which may have bad effects if the client runs with access privileges.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 src/fw.c |   14 ++++++++++----
 1 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/src/fw.c b/src/fw.c
index fc4908e..d63d0da 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -9,6 +9,7 @@
  * details.
  */
 
+#include <ctype.h>
 #include <stdlib.h>
 #include <string.h>
 #include <stdio.h>
@@ -108,6 +109,13 @@ default_bus_reset_handler(raw1394handle_t handle, unsigned int gen)
 }
 
 static int
+is_fw_device_name(char *name)
+{
+	return strncmp(name, FW_DEVICE_PREFIX, strlen(FW_DEVICE_PREFIX)) == 0
+	       && isdigit(name[strlen(FW_DEVICE_PREFIX)]);
+}
+
+static int
 scan_devices(fw_handle_t handle)
 {
 	DIR *dir;
@@ -132,8 +140,7 @@ scan_devices(fw_handle_t handle)
 		if (de == NULL)
 			break;
 
-		if (strncmp(de->d_name,
-			    FW_DEVICE_PREFIX, strlen(FW_DEVICE_PREFIX)) != 0)
+		if (!is_fw_device_name(de->d_name))
 			continue;
 
 		snprintf(filename, sizeof filename, FW_DEVICE_DIR "/%s", de->d_name);
@@ -327,8 +334,7 @@ handle_inotify(raw1394handle_t handle, struct epoll_closure *ec,
 	len = read(fwhandle->inotify_fd, event, BUFFER_SIZE);
 	if (!(event->mask & IN_CREATE))
 		return -1;
-	if (strncmp(event->name,
-		    FW_DEVICE_PREFIX, strlen(FW_DEVICE_PREFIX)) != 0)
+	if (!is_fw_device_name(event->name))
 		return 0;
 	snprintf(filename, sizeof filename, FW_DEVICE_DIR "/%s", event->name);
 	fd = open(filename, O_RDWR);
-- 
1.6.0.6


-- 
Stefan Richter
-=====-==--= -=-= =====
http://arcgraph.de/sr/




