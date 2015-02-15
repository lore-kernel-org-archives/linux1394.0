From: Aaro Koskinen <aaro.koskinen@iki.fi>
Subject: [PATCH] libraw1394: align fw_handle buffer for 64-bit access
Date: Sun, 15 Feb 2015 14:20:19 +0200
Message-Id: <1424002819-28555-1-git-send-email-aaro.koskinen@iki.fi>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>

Align fw_handle buffer for 64-bit access. This fixes SIGBUS on SPARC
when capturing DV stream with "dvgrab".

Signed-off-by: Aaro Koskinen <aaro.koskinen@iki.fi>
---
 src/fw.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/fw.h b/src/fw.h
index 0a079c7..f7daf07 100644
--- a/src/fw.h
+++ b/src/fw.h
@@ -131,7 +131,7 @@ struct fw_handle {
 		struct fw_cdev_iso_packet *packets;
 	} iso;
 
-	char buffer[BUFFER_SIZE];
+	__u64 buffer[BUFFER_SIZE / sizeof(__u64)];
 };
 typedef struct fw_handle *fw_handle_t;
 
-- 
2.2.0




