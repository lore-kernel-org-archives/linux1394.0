From: Ralf Moder <ralf.moder@hbm.com>
Subject: [PATCH] firewire: fix updating node_id and generation during bus
	reset storm
Date: Tue,  8 Dec 2015 14:38:32 +0100
Message-Id: <1449581912-30676-1-git-send-email-ralf.moder@hbm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Ralf Moder <muadib1968@mailbox.org>, Mario Molitor <mario.molitor@email.de>

In the case of a busreset storm it may happen that two or more
fw_devices are created, all pointing to the same node. In rare cases
it is possible, that one of these devices is revived before the release
of the other devices has finished (fw_device_release has not been
called). But during release (fw_device_release) the pointer of the
node to its associated device is set to NULL
(device->node->data = NULL;).

Now, when a FW_NODE_UPDATED event (in
case of a bus reset) is generated for this node, checking the node
pointer to its fw_device fails and nor the node_id neither the
generation for the device and hischilds (which still exists) are being
updated. The solution to this problem is creating a new fw_device with
"goto create;" (in case of FW_NODE_UPDATED and node-pointer to
device == NULL). In fw_device_init the old fw_device is now revived,
the node gets its pointer to fw_device again and node_id and generation
(for this fw_device and his children) are brought up to date.

Signed-off-by: Ralf Moder <muadib1968@mailbox.org>
Signed-off-by: Mario Molitor <mario.molitor@email.de>
---
 drivers/firewire/core-device.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firewire/core-device.c b/drivers/firewire/core-device.c
index f9e3aee..cb4c3d5 100644
--- a/drivers/firewire/core-device.c
+++ b/drivers/firewire/core-device.c
@@ -1288,7 +1288,7 @@ void fw_node_event(struct fw_card *card, struct fw_node *node, int event)
 	case FW_NODE_UPDATED:
 		device = node->data;
 		if (device == NULL)
-			break;
+			goto create;
 
 		device->node_id = node->node_id;
 		smp_wmb();  /* update node_id before generation */
-- 
1.9.1




