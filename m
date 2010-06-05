Date: Sat, 5 Jun 2010 17:12:27 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394 5/7] Always imply iso shutdown in fw_destroy_handle
In-Reply-To: <tkrat.d11bf14137977e95@s5r6.in-berlin.de>
Message-ID: <tkrat.f441cf061f70d273@s5r6.in-berlin.de>
References: <tkrat.d11bf14137977e95@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Dan Dennedy <dan@dennedy.org>

because ieee1394_destroy_handle does it too.  Otherwise, clients which rely on the
ieee1394 backend behaviour leak memory when running on the juju backend.

Also add the ability to call fw_iso_shutdown multiple times or before a successful
context initialization.  Faulty clients might rely on it based on ieee1394 backend
behaviour.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 src/fw-iso.c |    3 +++
 src/fw.c     |    3 +--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/src/fw-iso.c b/src/fw-iso.c
index d570299..f798c77 100644
--- a/src/fw-iso.c
+++ b/src/fw-iso.c
@@ -602,6 +602,9 @@ void fw_iso_stop(fw_handle_t handle)
 
 void fw_iso_shutdown(fw_handle_t handle)
 {
+	if (handle->iso.packets == NULL)
+		return;
+
 	if (handle->iso.state != ISO_STOPPED)
 		fw_iso_stop(handle);
 
diff --git a/src/fw.c b/src/fw.c
index f92c1b6..6c851e0 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -502,9 +502,8 @@ void fw_destroy_handle(fw_handle_t handle)
 
 		close(handle->devices[i].fd);
 	}
-
+	fw_iso_shutdown(handle);
 	close(handle->epoll_fd);
-
 	free(handle);
 
 	return;
-- 
1.6.4.4


-- 
Stefan Richter
-=====-==-=- -==- --=-=
http://arcgraph.de/sr/




