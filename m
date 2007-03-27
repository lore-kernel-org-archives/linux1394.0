From: =?utf-8?q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>
Subject: [PATCH] Increase the number of config rom retries and the retry delay.
Date: Tue, 27 Mar 2007 01:43:43 -0400
Message-Id: <11749742293309-git-send-email-krh@redhat.com>
In-Reply-To: <1174974229298-git-send-email-krh@redhat.com>
References: <11749742231824-git-send-email-krh@redhat.com>
	<11749742284140-git-send-email-krh@redhat.com>
	<11749742282224-git-send-email-krh@redhat.com>
	<1174974229298-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Some devices have a really long power-on cycle, and we fail to
successfully probe these if they're plugged in and then turned on.

There's really no down-side to bumping the number of retries and the
retry delay, and most devices will get picked up within the first couple
of retries anyway.
---
 drivers/firewire/fw-device.c |    4 ++--
 1 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/firewire/fw-device.c b/drivers/firewire/fw-device.c
index 2bf86aa..b786fce 100644
--- a/drivers/firewire/fw-device.c
+++ b/drivers/firewire/fw-device.c
@@ -604,8 +604,8 @@ static struct device_type fw_device_type = {
  * aggressive than that, since it scales pretty well; if 10 devices
  * are plugged in, they're all getting read within one second. */
 
-#define MAX_RETRIES	5
-#define RETRY_DELAY	(2 * HZ)
+#define MAX_RETRIES	10
+#define RETRY_DELAY	(3 * HZ)
 #define INITIAL_DELAY	(HZ / 2)
 
 static void fw_device_init(struct work_struct *work)
-- 
1.5.0.5




