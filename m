From: Andrew Morton <akpm@osdl.org>
Subject: dv1394 ioctl retval fix
Message-Id: <20050226155536.5749d142.akpm@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 26 15:58:30 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, Andi Kleen <ak@muc.de>

Guys, can I have a quick ack on this one for 2.6.11?



Fix a partial conversion to unlocked_ioctl().

drivers/ieee1394/dv1394.c: In function `handle_dv1394_init':
drivers/ieee1394/dv1394.c:2529: warning: comparison of distinct pointer types lacks a cast
drivers/ieee1394/dv1394.c: In function `handle_dv1394_get_status':
drivers/ieee1394/dv1394.c:2559: warning: comparison of distinct pointer types lacks a cast
drivers/ieee1394/dv1394.c: In function `dv1394_compat_ioctl':
drivers/ieee1394/dv1394.c:2593: warning: unused variable `err'


Signed-off-by: Andrew Morton <akpm@osdl.org>
---

 25-akpm/drivers/ieee1394/dv1394.c |   11 ++++-------
 1 files changed, 4 insertions(+), 7 deletions(-)

diff -puN drivers/ieee1394/dv1394.c~dv1394-ioctl-retval-fix drivers/ieee1394/dv1394.c
--- 25/drivers/ieee1394/dv1394.c~dv1394-ioctl-retval-fix	2005-02-26 10:43:18.028921984 -0700
+++ 25-akpm/drivers/ieee1394/dv1394.c	2005-02-26 10:43:18.033921224 -0700
@@ -2526,7 +2526,7 @@ static int handle_dv1394_init(struct fil
 	mm_segment_t old_fs;
 	int ret;
 
-	if (file->f_op->ioctl != dv1394_ioctl)
+	if (file->f_op->unlocked_ioctl != dv1394_ioctl)
 		return -EFAULT;
 
 	if (copy_from_user(&dv32, (void __user *)arg, sizeof(dv32)))
@@ -2542,8 +2542,7 @@ static int handle_dv1394_init(struct fil
 
 	old_fs = get_fs();
 	set_fs(KERNEL_DS);
-	ret = dv1394_ioctl(file,
-			   DV1394_IOC_INIT, (unsigned long)&dv);
+	ret = dv1394_ioctl(file, DV1394_IOC_INIT, (unsigned long)&dv);
 	set_fs(old_fs);
 
 	return ret;
@@ -2556,13 +2555,12 @@ static int handle_dv1394_get_status(stru
 	mm_segment_t old_fs;
 	int ret;
 
-	if (file->f_op->ioctl != dv1394_ioctl)
+	if (file->f_op->unlocked_ioctl != dv1394_ioctl)
 		return -EFAULT;
 
 	old_fs = get_fs();
 	set_fs(KERNEL_DS);
-	ret = dv1394_ioctl(file,
-			   DV1394_IOC_GET_STATUS, (unsigned long)&dv);
+	ret = dv1394_ioctl(file, DV1394_IOC_GET_STATUS, (unsigned long)&dv);
 	set_fs(old_fs);
 
 	if (!ret) {
@@ -2590,7 +2588,6 @@ static int handle_dv1394_get_status(stru
 static long dv1394_compat_ioctl(struct file *file, unsigned int cmd,
 			       unsigned long arg)
 {
-	int err;
 	switch (cmd) {
 	case DV1394_IOC_SHUTDOWN:
 	case DV1394_IOC_SUBMIT_FRAMES:
_




