From: Michael Buesch <mb@bu3sch.de>
Subject: [PATCH] raw1394: Do not leak memory on failed trylock.
Date: Sun, 19 Jul 2009 21:40:39 +0200
MIME-Version: 1.0
Message-Id: <200907192140.40026.mb@bu3sch.de>
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ben.collins@ubuntu.com, stefanr@s5r6.in-berlin.de
Cc: linux1394-devel@lists.sourceforge.net

Do not leak the allocated memory in case the mutex_trylock() failed
to acquire the lock.

Signed-off-by: Michael Buesch <mb@bu3sch.de>
Cc: stable@kernel.org

---

This patch is only compiletested.

---
 drivers/ieee1394/raw1394.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- linux-2.6.orig/drivers/ieee1394/raw1394.c
+++ linux-2.6/drivers/ieee1394/raw1394.c
@@ -2265,22 +2265,24 @@ static ssize_t raw1394_write(struct file
 	if (req == NULL) {
 		return -ENOMEM;
 	}
 	req->file_info = fi;
 
 	if (copy_from_user(&req->req, buffer, sizeof(struct raw1394_request))) {
 		free_pending_request(req);
 		return -EFAULT;
 	}
 
-	if (!mutex_trylock(&fi->state_mutex))
+	if (!mutex_trylock(&fi->state_mutex)) {
+		free_pending_request(req);
 		return -EAGAIN;
+	}
 
 	switch (fi->state) {
 	case opened:
 		retval = state_opened(fi, req);
 		break;
 
 	case initialized:
 		retval = state_initialized(fi, req);
 		break;
 

-- 
Greetings, Michael.



