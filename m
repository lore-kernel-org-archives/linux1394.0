From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH] staging/fwserial: Fix compiler warning
Date: Wed, 30 Jan 2013 16:18:50 -0500
Message-Id: <1359580730-16850-1-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <51097c8c.sP6IEPTyQZnp6SNc%fengguang.wu@intel.com>
References: <51097c8c.sP6IEPTyQZnp6SNc%fengguang.wu@intel.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: devel@driverdev.osuosl.org, kbuild test robot <fengguang.wu@intel.com>, linux1394-devel@lists.sourceforge.net, Dan Carpenter <dan.carpenter@oracle.com>

Fix:
drivers/staging/fwserial/fwserial.c:581:3: warning: format '%ld' expects argument of type 'long int', but argument 4 has type 'size_t'

Reported-by: kbuild test robot <fengguang.wu@intel.com>
Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/staging/fwserial/fwserial.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fwserial/fwserial.c b/drivers/staging/fwserial/fwserial.c
index 5d22b6c..d47f118 100644
--- a/drivers/staging/fwserial/fwserial.c
+++ b/drivers/staging/fwserial/fwserial.c
@@ -575,7 +575,7 @@ static int fwtty_buffer_rx(struct fwtty_port *port, unsigned char *d, size_t n)
 	size_t size = (n + sizeof(struct buffered_rx) + 0xFF) & ~0xFF;
 
 	if (port->buffered + n > HIGH_WATERMARK) {
-		fwtty_err_ratelimited(port, "overflowed rx buffer: buffered: %d new: %ld wtrmk: %d",
+		fwtty_err_ratelimited(port, "overflowed rx buffer: buffered: %d new: %zu wtrmk: %d",
 				      port->buffered, n, HIGH_WATERMARK);
 		return 0;
 	}
-- 
1.8.1.1




