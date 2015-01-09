From: Nicholas Krause <xerofoify@gmail.com>
Subject: [PATCH] media;
	firewire: Remove no longer needed fix me comment in firedtv-ci.c for
	the function,fdtv_ca_ioctl
Date: Fri,  9 Jan 2015 16:17:01 -0500
Message-Id: <1420838221-3957-1-git-send-email-xerofoify@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stefanr@s5r6.in-berlin.de
Cc: linux-media@vger.kernel.org, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, mchehab@osg.samsung.com

Removes the no longer fix me comment for if we need to set the tuner status with
the line, avc_tuner_status(fdtv, &stat). This line is needed in order to set the
tuner status after we have through the switch statement checking what fdtv function
we need to call to use to try and setup the hardware successfully.

Signed-off-by: Nicholas Krause <xerofoify@gmail.com>
---
 drivers/media/firewire/firedtv-ci.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/media/firewire/firedtv-ci.c b/drivers/media/firewire/firedtv-ci.c
index e63f582..9c038ba 100644
--- a/drivers/media/firewire/firedtv-ci.c
+++ b/drivers/media/firewire/firedtv-ci.c
@@ -201,7 +201,6 @@ static int fdtv_ca_ioctl(struct file *file, unsigned int cmd, void *arg)
 		err = -EOPNOTSUPP;
 	}
 
-	/* FIXME Is this necessary? */
 	avc_tuner_status(fdtv, &stat);
 
 	return err;
-- 
2.1.0




