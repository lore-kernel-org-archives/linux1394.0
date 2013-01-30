From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH] staging/fwserial: Annotate rcu pointers with __rcu
Date: Wed, 30 Jan 2013 17:44:16 -0500
Message-Id: <1359585856-22856-1-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <51097c8c.sP6IEPTyQZnp6SNc%fengguang.wu@intel.com>
References: <51097c8c.sP6IEPTyQZnp6SNc%fengguang.wu@intel.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, kbuild test robot <fengguang.wu@intel.com>
Cc: devel@driverdev.osuosl.org, linux1394-devel@lists.sourceforge.net

Fixes these sparse warnings:
drivers/staging/fwserial/fwserial.c:430:16: sparse: incompatible types in comparison expression (different address spaces)
drivers/staging/fwserial/fwserial.c:699:30: sparse: incompatible types in comparison expression (different address spaces)
drivers/staging/fwserial/fwserial.c:802:16: sparse: incompatible types in comparison expression (different address spaces)
drivers/staging/fwserial/fwserial.c:898:16: sparse: incompatible types in comparison expression (different address spaces)
drivers/staging/fwserial/fwserial.c:1842:14: sparse: incompatible types in comparison expression (different address spaces)

Reported-by: kbuild test robot <fengguang.wu@intel.com>
Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/staging/fwserial/fwserial.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fwserial/fwserial.h b/drivers/staging/fwserial/fwserial.h
index 6c179f0..ae499db 100644
--- a/drivers/staging/fwserial/fwserial.h
+++ b/drivers/staging/fwserial/fwserial.h
@@ -276,7 +276,7 @@ struct fwtty_port {
 				   loopback:1;
 	unsigned long		   flags;
 
-	struct fwtty_peer	   *peer;
+	struct fwtty_peer __rcu	   *peer;
 
 	struct async_icount	   icount;
 	struct stats		   stats;
-- 
1.8.1.1




