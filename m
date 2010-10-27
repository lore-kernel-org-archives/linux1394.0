From: Peter Hurley <phurley@charter.net>
Subject: [PATCH libraw1394 3/4] Reset device fd upon error condition in
	handle_inotify()
Date: Wed, 27 Oct 2010 09:28:24 -0400
Message-Id: <1288186104-3146-1-git-send-email-phurley@charter.net>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

If an error is encountered while adding a new device in inotify
handling, make sure the fd is marked invalid (-1).

Signed-off-by: Peter Hurley <phurley@charter.net>
---
 src/fw.c |    1 +
 1 files changed, 1 insertions(+), 0 deletions(-)

diff --git a/src/fw.c b/src/fw.c
index 9eda999..47fd1d1 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -425,6 +425,7 @@ handle_inotify(raw1394handle_t handle, struct epoll_closure *ec,
 	ep.data.ptr = &fwhandle->devices[i].closure;
 	if (epoll_ctl(fwhandle->epoll_fd, EPOLL_CTL_ADD, fd, &ep) < 0) {
 		close(fd);
+		fwhandle->devices[i].fd = -1;
 		return -1;
 	}
 
-- 
1.7.0.4




