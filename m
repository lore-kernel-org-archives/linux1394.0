Date: Fri, 26 Jan 2007 10:30:10 -0500
From: Kristian =?utf-8?B?SMO4Z3NiZXJn?= <krh@redhat.com>
Subject: [PATCH 8/10] Fix bit shift typo.
Message-ID: <20070126153010.GI2677@dinky.bitplanet.net>
Mime-Version: 1.0
Sender: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@dinky.bitplanet.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Signed-off-by: Kristian Hoegsberg <krh@redhat.com>
---
 drivers/firewire/fw-transaction.c |    2 +-
 1 files changed, 1 insertions(+), 1 deletions(-)

diff --git a/drivers/firewire/fw-transaction.c b/drivers/firewire/fw-transaction.c
index 8387c8e..4a48e2d 100644
--- a/drivers/firewire/fw-transaction.c
+++ b/drivers/firewire/fw-transaction.c
@@ -48,7 +48,7 @@
 
 #define header_get_tcode(q)		(((q) >> 4) & 0x0f)
 #define header_get_tlabel(q)		(((q) >> 10) & 0x3f)
-#define header_get_rcode(q)		(((q) >> 4) & 0x0f)
+#define header_get_rcode(q)		(((q) >> 12) & 0x0f)
 #define header_get_destination(q)	(((q) >> 16) & 0xffff)
 #define header_get_source(q)		(((q) >> 16) & 0xffff)
 #define header_get_offset_high(q)	(((q) >> 0) & 0xffff)
-- 
1.4.4.2




