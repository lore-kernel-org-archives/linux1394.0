Message-ID: <4DC9611A.6070508@ladisch.de>
Date: Tue, 10 May 2011 18:00:26 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH 2/3] ALSA: isight: synchronize iso packet buffers for DMA
References: <4DC960B2.40406@ladisch.de>
In-Reply-To: <4DC960B2.40406@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Ensure that the packet payload can be properly read on architectures
with non-coherent caches.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
---
 sound/firewire/isight.c |    1 +
 1 file changed, 1 insertion(+)

--- a/sound/firewire/isight.c
+++ b/sound/firewire/isight.c
@@ -178,6 +178,7 @@ static void isight_packet(struct fw_iso_
 	if (isight->packet_index < 0)
 		return;
 	index = isight->packet_index;
+	iso_packets_buffer_sync(&isight->buffer, isight->unit, index, 1);
 	payload = isight->buffer.packets[index].buffer;
 	length = be32_to_cpup(header) >> 16;
 



