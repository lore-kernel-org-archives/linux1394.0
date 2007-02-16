From: =?utf-8?q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>
Subject: [PATCH] Set correct buffer lengths for dualbuffer DMA descriptor.
Date: Fri, 16 Feb 2007 17:34:45 -0500
Message-Id: <1171665305707-git-send-email-krh@redhat.com>
In-Reply-To: <11716653053061-git-send-email-krh@redhat.com>
References: <11716652912477-git-send-email-krh@redhat.com>
	<11716652973868-git-send-email-krh@redhat.com>
	<11716652983965-git-send-email-krh@redhat.com>
	<1171665299175-git-send-email-krh@redhat.com>
	<1171665301293-git-send-email-krh@redhat.com>
	<1171665302947-git-send-email-krh@redhat.com>
	<11716653021856-git-send-email-krh@redhat.com>
	<11716653033321-git-send-email-krh@redhat.com>
	<11716653041254-git-send-email-krh@redhat.com>
	<11716653053061-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

---
 drivers/firewire/fw-ohci.c |    7 +++----
 1 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/firewire/fw-ohci.c b/drivers/firewire/fw-ohci.c
index b5a1545..76ac70a 100644
--- a/drivers/firewire/fw-ohci.c
+++ b/drivers/firewire/fw-ohci.c
@@ -1583,10 +1583,7 @@ ohci_queue_iso_receive(struct fw_iso_context *base,
 					  descriptor_branch_always);
 		db->first_size = cpu_to_le16(ctx->base.header_size);
 		db->first_req_count = cpu_to_le16(p->header_length);
-		db->second_req_count = cpu_to_le16(p->payload_length);
-		db->first_res_count = cpu_to_le16(db->first_req_count);
-		db->second_res_count = cpu_to_le16(db->second_req_count);
-
+		db->first_res_count = db->first_req_count;
 		db->first_buffer = cpu_to_le32(d_bus + sizeof *db);
 		
 		if (offset + rest < PAGE_SIZE)
@@ -1594,6 +1591,8 @@ ohci_queue_iso_receive(struct fw_iso_context *base,
 		else
 			length = PAGE_SIZE - offset;
 
+		db->second_req_count = cpu_to_le16(length);
+		db->second_res_count = db->second_req_count;
 		page_bus = page_private(buffer->pages[page]);
 		db->second_buffer = cpu_to_le32(page_bus + offset);
 
-- 
1.4.4.2




