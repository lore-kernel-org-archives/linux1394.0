Message-ID: <4F67A022.7040008@ladisch.de>
Date: Mon, 19 Mar 2012 22:07:46 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH] Implement raw1394_iso_recv_flush() on Juju
References: <4F5E607B.1010109@ladisch.de>	<20120317112224.68de1303@stein>	<4F6622CC.4080704@ladisch.de>	<4F66242F.8090504@ladisch.de>	<20120318224922.33d93f74@stein>	<4F66F5ED.2090206@ladisch.de>
	<20120319142401.37312ea7@stein>
In-Reply-To: <20120319142401.37312ea7@stein>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Alexander Neundorf <neundorf@kde.org>

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
---
 src/fw-iso.c |    7 ++++++-
 1 files changed, 6 insertions(+), 1 deletions(-)

diff --git a/src/fw-iso.c b/src/fw-iso.c
index d44a945..ea0a249 100644
--- a/src/fw-iso.c
+++ b/src/fw-iso.c
@@ -431,9 +431,14 @@ int fw_iso_xmit_sync(raw1394handle_t handle)

 int fw_iso_recv_flush(fw_handle_t handle)
 {
-	/* FIXME: huh, we'll need kernel support here... */
+#ifdef FW_CDEV_IOC_FLUSH_ISO /* added in kernel 3.4 */
+	struct fw_cdev_flush_iso flush;

+	flush.handle = handle->iso.kernel_handle;
+	return ioctl(handle->iso.fd, FW_CDEV_IOC_FLUSH_ISO, &flush);
+#else
 	return 0;
+#endif /* defined(FW_CDEV_IOC_FLUSH_ISO) */
 }

 static unsigned int



