From: =?utf-8?q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>
Subject: [PATCH] Fix the range check for the queue_iso payload pointer.
Date: Tue, 27 Mar 2007 21:35:41 -0400
Message-Id: <1175045741643-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>


Signed-off-by: Kristian HÃ¸gsberg <krh@redhat.com>
---

 drivers/firewire/fw-device-cdev.c |    2 +-
 1 files changed, 1 insertions(+), 1 deletions(-)

diff --git a/drivers/firewire/fw-device-cdev.c b/drivers/firewire/fw-device-cdev.c
index f9f2688..6f378f9 100644
--- a/drivers/firewire/fw-device-cdev.c
+++ b/drivers/firewire/fw-device-cdev.c
@@ -626,7 +626,7 @@ static int ioctl_queue_iso(struct client *client, void __user *arg)
 	 * and the request.data pointer is ignored.*/
 
 	payload = (unsigned long)request.data - client->vm_start;
-	payload_end = payload + (client->buffer.page_count << PAGE_SHIFT);
+	payload_end = client->buffer.page_count << PAGE_SHIFT;
 	if (request.data == 0 || client->buffer.pages == NULL ||
 	    payload >= payload_end) {
 		payload = 0;
-- 
1.5.0.5




