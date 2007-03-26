From: =?utf-8?q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>
Subject: [PATCH] Remember to set the driver_data pointer when queueing a
	packet.
Date: Mon, 26 Mar 2007 19:18:19 -0400
Message-Id: <11749510992612-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>


Signed-off-by: Kristian HÃ¸gsberg <krh@redhat.com>
---

Here's a patch to fix an embarrasing omission...

cheers,
Kristian

 drivers/firewire/fw-ohci.c |    1 +
 1 files changed, 1 insertions(+), 0 deletions(-)

diff --git a/drivers/firewire/fw-ohci.c b/drivers/firewire/fw-ohci.c
index abb9dc1..afd1817 100644
--- a/drivers/firewire/fw-ohci.c
+++ b/drivers/firewire/fw-ohci.c
@@ -628,6 +628,7 @@ at_context_queue_packet(struct context *ctx, struct fw_packet *packet)
 
 	driver_data = (struct driver_data *) &d[3];
 	driver_data->packet = packet;
+	packet->driver_data = driver_data;
 	
 	if (packet->payload_length > 0) {
 		payload_bus =
-- 
1.5.0.5




