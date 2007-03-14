From: =?utf-8?q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>
Subject: [PATCH 5/6] Free pending transactions on cdev release.
Date: Wed, 14 Mar 2007 17:34:57 -0400
Message-Id: <11739081052510-git-send-email-krh@redhat.com>
In-Reply-To: <11739081051218-git-send-email-krh@redhat.com>
References: <11739080981462-git-send-email-krh@redhat.com>
	<1173908104316-git-send-email-krh@redhat.com>
	<11739081041564-git-send-email-krh@redhat.com>
	<11739081051218-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>


Signed-off-by: Kristian HÃ¸gsberg <krh@redhat.com>
---
 drivers/firewire/fw-device-cdev.c |    4 +++-
 1 files changed, 3 insertions(+), 1 deletions(-)

diff --git a/drivers/firewire/fw-device-cdev.c b/drivers/firewire/fw-device-cdev.c
index d38aaf7..6c62719 100644
--- a/drivers/firewire/fw-device-cdev.c
+++ b/drivers/firewire/fw-device-cdev.c
@@ -827,8 +827,10 @@ static int fw_device_op_release(struct inode *inode, struct file *file)
 		kfree(r);
 	}
 
-	list_for_each_entry_safe(t, next_t, &client->transaction_list, link)
+	list_for_each_entry_safe(t, next_t, &client->transaction_list, link) {
 		fw_cancel_transaction(client->device->card, &t->transaction);
+		kfree(t);
+	}
 
 	/* FIXME: We should wait for the async tasklets to stop
 	 * running before freeing the memory. */
-- 
1.4.4.2




