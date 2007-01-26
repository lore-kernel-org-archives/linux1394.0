Date: Fri, 26 Jan 2007 10:29:52 -0500
From: Kristian =?utf-8?B?SMO4Z3NiZXJn?= <krh@localhost.localdomain>
Subject: [PATCH 5/10] Add lock transaction opcodes to fw-device-cdev.h.
Message-ID: <20070126152952.GF2677@dinky.bitplanet.net>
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
 drivers/firewire/fw-device-cdev.h |    8 ++++++++
 1 files changed, 8 insertions(+), 0 deletions(-)

diff --git a/drivers/firewire/fw-device-cdev.h b/drivers/firewire/fw-device-cdev.h
index b934272..ddbae43 100644
--- a/drivers/firewire/fw-device-cdev.h
+++ b/drivers/firewire/fw-device-cdev.h
@@ -37,6 +37,14 @@
 #define TCODE_STREAM_DATA		10
 #define TCODE_LOCK_RESPONSE		11
 
+#define TCODE_LOCK_MASK_SWAP		0x11
+#define TCODE_LOCK_COMPARE_SWAP		0x12
+#define TCODE_LOCK_FETCH_ADD		0x13
+#define TCODE_LOCK_LITTLE_ADD		0x14
+#define TCODE_LOCK_BOUNDED_ADD		0x15
+#define TCODE_LOCK_WRAP_ADD		0x16
+#define TCODE_LOCK_VENDOR_DEPENDENT	0x17
+
 #define RCODE_COMPLETE			0x0
 #define RCODE_CONFLICT_ERROR		0x4
 #define RCODE_DATA_ERROR		0x5
-- 
1.4.4.2




