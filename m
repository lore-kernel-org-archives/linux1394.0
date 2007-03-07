From: =?utf-8?q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>
Subject: [PATCH 18/21] Add generation field to send_request ioctl struct.
Date: Wed,  7 Mar 2007 12:12:53 -0500
Message-Id: <11732875901701-git-send-email-krh@redhat.com>
In-Reply-To: <11732875901425-git-send-email-krh@redhat.com>
References: <11732875761237-git-send-email-krh@redhat.com>
	<1173287581548-git-send-email-krh@redhat.com>
	<117328758213-git-send-email-krh@redhat.com>
	<1173287583255-git-send-email-krh@redhat.com>
	<1173287583305-git-send-email-krh@redhat.com>
	<11732875841818-git-send-email-krh@redhat.com>
	<11732875843767-git-send-email-krh@redhat.com>
	<11732875851701-git-send-email-krh@redhat.com>
	<11732875851991-git-send-email-krh@redhat.com>
	<11732875863740-git-send-email-krh@redhat.com>
	<11732875863605-git-send-email-krh@redhat.com>
	<11732875872752-git-send-email-krh@redhat.com>
	<11732875872979-git-send-email-krh@redhat.com>
	<11732875883094-git-send-email-krh@redhat.com>
	<11732875882254-git-send-email-krh@redhat.com>
	<11732875893599-git-send-email-krh@redhat.com>
	<11732875901425-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>


Signed-off-by: Kristian HÃ¸gsberg <krh@redhat.com>
---
 drivers/firewire/fw-device-cdev.c |    2 +-
 drivers/firewire/fw-device-cdev.h |    1 +
 2 files changed, 2 insertions(+), 1 deletions(-)

diff --git a/drivers/firewire/fw-device-cdev.c b/drivers/firewire/fw-device-cdev.c
index 68428d0..7b0efcc 100644
--- a/drivers/firewire/fw-device-cdev.c
+++ b/drivers/firewire/fw-device-cdev.c
@@ -359,7 +359,7 @@ static ssize_t ioctl_send_request(struct client *client, void __user *arg)
 	fw_send_request(device->card, &response->transaction,
 			request.tcode & 0x1f,
 			device->node->node_id,
-			device->card->generation,
+			request.generation,
 			device->node->max_speed,
 			request.offset,
 			response->response.data, request.length,
diff --git a/drivers/firewire/fw-device-cdev.h b/drivers/firewire/fw-device-cdev.h
index 0cc4b08..f1c4b74 100644
--- a/drivers/firewire/fw-device-cdev.h
+++ b/drivers/firewire/fw-device-cdev.h
@@ -151,6 +151,7 @@ struct fw_cdev_send_request {
 	__u64 offset;
 	__u64 closure;
 	__u64 data;
+	__u32 generation;
 };
 
 struct fw_cdev_send_response {
-- 
1.4.4.2




