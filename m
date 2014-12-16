From: Nicholas Krause <xerofoify@gmail.com>
Subject: [PATCH] drivers:firewire: Add proper if statement check for if
	user_length is not less then length in nosy.c for the function,
	packet_buffer_get
Date: Tue, 16 Dec 2014 15:00:55 -0500
Message-Id: <1418760055-24358-1-git-send-email-xerofoify@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stefanr@s5r6.in-berlin.de
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Adds proper if statement check to see if user_length is not larger then length in the function,packet_buffer_get.  If the user_length is not larger we return -EMGSIZE as we cannot
continue and must return a code error to the caller of the function,packet_buffer_get.

Signed-off-by: Nicholas Krause <xerofoify@gmail.com>
---
 drivers/firewire/nosy.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/firewire/nosy.c b/drivers/firewire/nosy.c
index 76b2d39..53dc01e 100644
--- a/drivers/firewire/nosy.c
+++ b/drivers/firewire/nosy.c
@@ -160,11 +160,11 @@ packet_buffer_get(struct client *client, char __user *data, size_t user_length)
 	if (atomic_read(&buffer->size) == 0)
 		return -ENODEV;
 
-	/* FIXME: Check length <= user_length. */
-
 	end = buffer->data + buffer->capacity;
 	length = buffer->head->length;
-
+
+	if (length > user_length)
+		return -EMSGSIZE;
 	if (&buffer->head->data[length] < end) {
 		if (copy_to_user(data, buffer->head->data, length))
 			return -EFAULT;
-- 
2.1.0




