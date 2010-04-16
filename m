From: Peter Hurley <phurley@charter.net>
Subject: [PATCH libraw1394] Fix for overlooked device HUP with 'firewire' stack
Date: Fri, 16 Apr 2010 14:15:40 -0400
Message-Id: <1271441740-16651-1-git-send-email-phurley@charter.net>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

From: Peter Hurley <phurley at charter.net>

==============================
Please consider applying this patch as this problem has been rediscovered
several times.

- On 5 Aug 2009, here
http://thread.gmane.org/gmane.linux.kernel.firewire.devel/13330
- Again on 22 Jan 2010, here
http://thread.gmane.org/gmane.linux.kernel.firewire.devel/13779
==============================

When EPOLLHUP event is recv'd in fw_loop_iterate(), it is or'd
with EPOLLERR. The EPOLLHUP event was then overlooked in
handle_device_event() with unpredictable-but-generally bad results.
---
 src/fw.c |    2 +-
 1 files changed, 1 insertions(+), 1 deletions(-)

diff --git a/src/fw.c b/src/fw.c
index 7277253..d525ac9 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -262,7 +262,7 @@ handle_device_event(raw1394handle_t handle,
 	int i;
 
 	i = device - fwhandle->devices;
-	if (events == EPOLLHUP)
+	if (events & EPOLLHUP)
 		return handle_lost_device(fwhandle, i);
 
 	len = read(fwhandle->devices[i].fd,
-- 
1.6.3.3




